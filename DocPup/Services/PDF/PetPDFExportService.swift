import UIKit

/// Builds a single-pet, vet-oriented PDF using `UIGraphicsPDFRenderer`. No networking or persistence.
enum PetPDFExportService {
    enum ExportError: Error {
        case couldNotWriteFile
    }

    private static let pageWidth: CGFloat = 612
    private static let pageHeight: CGFloat = 792
    private static let margin: CGFloat = 48

    private static let titleColor = UIColor(red: 0.18, green: 0.2, blue: 0.24, alpha: 1)
    private static let bodyColor = UIColor(red: 0.24, green: 0.28, blue: 0.33, alpha: 1)
    private static let mutedColor = UIColor(red: 0.4, green: 0.44, blue: 0.5, alpha: 1)

    static func generateVetSummaryPDF(for pet: Pet) throws -> URL {
        let pageRect = CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight)
        let renderer = UIGraphicsPDFRenderer(bounds: pageRect)

        let data = renderer.pdfData { context in
            let writer = PDFWriter(
                context: context,
                pageBottom: pageRect.maxY,
                margin: margin,
                contentWidth: pageWidth - margin * 2
            )
            writer.beginPage()

            writer.drawCenteredTitle("DocPup Pet Health Summary", fontSize: 18)
            writer.drawSpacing(6)
            writer.drawCenteredSubtitle(pet.name, fontSize: 15)
            writer.drawSpacing(4)
            writer.drawGeneratedDate()
            writer.drawSpacing(18)

            writer.drawSectionHeader("Pet overview")
            writer.drawKeyValue("Name", pet.name)
            writer.drawKeyValue("Nickname", pet.nickname.isEmpty ? "—" : pet.nickname)
            writer.drawKeyValue("Species", pet.species)
            writer.drawKeyValue("Breed", pet.breed.isEmpty ? "—" : pet.breed)
            writer.drawKeyValue("Age / birthday", pet.ageDisplayLine)
            writer.drawKeyValue("Sex", pet.sex.rawValue)
            writer.drawKeyValue("Spayed / neutered", pet.spayNeuterStatus.rawValue)
            if let chip = pet.microchipNumber, !chip.isEmpty {
                writer.drawKeyValue("Microchip", chip)
            } else {
                writer.drawKeyValue("Microchip", "—")
            }
            if let notes = pet.importantNotes, !notes.isEmpty {
                writer.drawSpacing(6)
                writer.drawLabel("Important notes")
                writer.drawParagraph(notes)
            }
            writer.drawSpacing(16)

            writer.drawSectionHeader("Medical alerts")
            writer.drawKeyValue(
                "Allergies",
                pet.hasAllergies
                    ? "Yes — confirm with pet parent; see Important notes if provided."
                    : "None indicated on profile."
            )
            writer.drawKeyValue(
                "Current medications",
                pet.hasMedications
                    ? "Yes — confirm with pet parent; see Important notes if provided."
                    : "None indicated on profile."
            )
            writer.drawSpacing(16)

            writer.drawSectionHeader("Vaccination records")
            if pet.vaccinations.isEmpty {
                writer.drawParagraph("No vaccination records in DocPup yet.")
            } else {
                for record in pet.vaccinations {
                    writer.ensureSpace(minHeight: 64)
                    writer.drawParagraph("• \(record.vaccineName)", bold: true)
                    writer.drawIndentedLine("Given: \(VaccinationRecord.listDateFormatter.string(from: record.dateGiven))")
                    if let next = record.nextDueDate {
                        writer.drawIndentedLine("Next due: \(VaccinationRecord.listDateFormatter.string(from: next))")
                    } else {
                        writer.drawIndentedLine("Next due: —")
                    }
                    writer.drawIndentedLine("Vet / clinic: \(record.vetOrClinicName.isEmpty ? "—" : record.vetOrClinicName)")
                    if let n = record.notes, !n.isEmpty {
                        writer.drawIndentedLine("Notes: \(n)")
                    }
                    writer.drawSpacing(6)
                }
            }
            writer.drawSpacing(16)

            writer.drawSectionHeader("Vet contacts")
            writer.drawContactsSubsection("Primary vet", contacts: pet.vetContacts.filter { $0.type == .primary })
            writer.drawContactsSubsection("Emergency vet", contacts: pet.vetContacts.filter { $0.type == .emergency })
            writer.drawContactsSubsection("Specialists", contacts: pet.vetContacts.filter { $0.type == .specialist })

            writer.drawSpacing(20)
            writer.drawFooterNote()
        }

        let safeName = pet.name
            .replacingOccurrences(of: "/", with: "-")
            .replacingOccurrences(of: ":", with: "-")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let fileName = "DocPup-\(safeName.isEmpty ? "Pet" : safeName)-HealthSummary.pdf"
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)

        do {
            try data.write(to: url, options: .atomic)
            return url
        } catch {
            throw ExportError.couldNotWriteFile
        }
    }

    // MARK: - PDFWriter

    private final class PDFWriter {
        private let context: UIGraphicsPDFRendererContext
        private let pageBottom: CGFloat
        private let margin: CGFloat
        private let contentWidth: CGFloat
        private var cursorY: CGFloat

        init(context: UIGraphicsPDFRendererContext, pageBottom: CGFloat, margin: CGFloat, contentWidth: CGFloat) {
            self.context = context
            self.pageBottom = pageBottom
            self.margin = margin
            self.contentWidth = contentWidth
            self.cursorY = margin
        }

        func beginPage() {
            context.beginPage()
            cursorY = margin
        }

        func ensureSpace(minHeight: CGFloat) {
            if cursorY + minHeight > pageBottom - margin {
                beginPage()
            }
        }

        func drawSpacing(_ pts: CGFloat) {
            cursorY += pts
        }

        func drawCenteredTitle(_ text: String, fontSize: CGFloat) {
            let font = UIFont.systemFont(ofSize: fontSize, weight: .semibold)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.titleColor]
            let size = (text as NSString).size(withAttributes: attrs)
            let x = margin + (contentWidth - size.width) / 2
            (text as NSString).draw(at: CGPoint(x: x, y: cursorY), withAttributes: attrs)
            cursorY += size.height
        }

        func drawCenteredSubtitle(_ text: String, fontSize: CGFloat) {
            let font = UIFont.systemFont(ofSize: fontSize, weight: .medium)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.bodyColor]
            let size = (text as NSString).size(withAttributes: attrs)
            let x = margin + (contentWidth - size.width) / 2
            (text as NSString).draw(at: CGPoint(x: x, y: cursorY), withAttributes: attrs)
            cursorY += size.height
        }

        func drawGeneratedDate() {
            let df = DateFormatter()
            df.dateStyle = .long
            df.timeStyle = .none
            let text = "Generated: \(df.string(from: Date()))"
            let font = UIFont.systemFont(ofSize: 10, weight: .regular)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.mutedColor]
            let size = (text as NSString).size(withAttributes: attrs)
            let x = margin + (contentWidth - size.width) / 2
            (text as NSString).draw(at: CGPoint(x: x, y: cursorY), withAttributes: attrs)
            cursorY += size.height
        }

        func drawSectionHeader(_ text: String) {
            ensureSpace(minHeight: 28)
            let font = UIFont.systemFont(ofSize: 13, weight: .semibold)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.titleColor]
            (text as NSString).draw(at: CGPoint(x: margin, y: cursorY), withAttributes: attrs)
            cursorY += font.lineHeight + 4
            let lineY = cursorY
            context.cgContext.setStrokeColor(PetPDFExportService.mutedColor.withAlphaComponent(0.35).cgColor)
            context.cgContext.setLineWidth(0.5)
            context.cgContext.move(to: CGPoint(x: margin, y: lineY))
            context.cgContext.addLine(to: CGPoint(x: margin + contentWidth, y: lineY))
            context.cgContext.strokePath()
            cursorY += 8
        }

        func drawKeyValue(_ label: String, _ value: String) {
            ensureSpace(minHeight: 18)
            let labelFont = UIFont.systemFont(ofSize: 10, weight: .semibold)
            let valueFont = UIFont.systemFont(ofSize: 10, weight: .regular)
            let labelAttrs: [NSAttributedString.Key: Any] = [.font: labelFont, .foregroundColor: PetPDFExportService.mutedColor]
            let valueAttrs: [NSAttributedString.Key: Any] = [.font: valueFont, .foregroundColor: PetPDFExportService.bodyColor]
            let labelText = "\(label): " as NSString
            let lw = labelText.size(withAttributes: labelAttrs).width
            labelText.draw(at: CGPoint(x: margin, y: cursorY), withAttributes: labelAttrs)
            (value as NSString).draw(at: CGPoint(x: margin + lw, y: cursorY), withAttributes: valueAttrs)
            cursorY += max(labelFont.lineHeight, valueFont.lineHeight) + 3
        }

        func drawLabel(_ text: String) {
            ensureSpace(minHeight: 14)
            let font = UIFont.systemFont(ofSize: 10, weight: .semibold)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.mutedColor]
            (text as NSString).draw(at: CGPoint(x: margin, y: cursorY), withAttributes: attrs)
            cursorY += font.lineHeight + 2
        }

        func drawParagraph(_ text: String, bold: Bool = false) {
            let font = UIFont.systemFont(ofSize: 10, weight: bold ? .semibold : .regular)
            let attrs: [NSAttributedString.Key: Any] = [
                .font: font,
                .foregroundColor: PetPDFExportService.bodyColor,
            ]
            let attributed = NSAttributedString(string: text, attributes: attrs)
            paginateIfNeeded(for: attributed, width: contentWidth, bottomSlop: 8)
            let maxH = pageBottom - margin - cursorY
            let box = CGRect(x: margin, y: cursorY, width: contentWidth, height: maxH)
            let h = drawAttributed(attributed, in: box)
            cursorY += h + 4
        }

        func drawBullet(_ text: String) {
            ensureSpace(minHeight: 24)
            let font = UIFont.systemFont(ofSize: 10, weight: .regular)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.bodyColor]
            let bullet = "• " as NSString
            bullet.draw(at: CGPoint(x: margin, y: cursorY), withAttributes: attrs)
            let bulletW = bullet.size(withAttributes: attrs).width + 4
            let attributed = NSAttributedString(string: text, attributes: attrs)
            paginateIfNeeded(for: attributed, width: contentWidth - bulletW, bottomSlop: 8)
            let maxH = pageBottom - margin - cursorY
            let box = CGRect(x: margin + bulletW, y: cursorY, width: contentWidth - bulletW, height: maxH)
            let h = drawAttributed(attributed, in: box)
            cursorY += max(h, font.lineHeight) + 4
        }

        func drawIndentedLine(_ text: String) {
            let inset: CGFloat = 14
            let font = UIFont.systemFont(ofSize: 9.5, weight: .regular)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.bodyColor]
            let attributed = NSAttributedString(string: text, attributes: attrs)
            paginateIfNeeded(for: attributed, width: contentWidth - inset, bottomSlop: 8)
            let maxH = pageBottom - margin - cursorY
            let box = CGRect(x: margin + inset, y: cursorY, width: contentWidth - inset, height: maxH)
            let h = drawAttributed(attributed, in: box)
            cursorY += h + 2
        }

        func drawContactsSubsection(_ title: String, contacts: [VetContact]) {
            ensureSpace(minHeight: 22)
            let subFont = UIFont.systemFont(ofSize: 11, weight: .semibold)
            let subAttrs: [NSAttributedString.Key: Any] = [.font: subFont, .foregroundColor: PetPDFExportService.titleColor]
            (title as NSString).draw(at: CGPoint(x: margin, y: cursorY), withAttributes: subAttrs)
            cursorY += subFont.lineHeight + 6
            if contacts.isEmpty {
                drawIndentedLine("None listed.")
                drawSpacing(4)
                return
            }
            for c in contacts {
                ensureSpace(minHeight: 48)
                drawIndentedLine("\(c.name) — \(c.clinicName)")
                drawIndentedLine("Phone: \(c.phone)")
                if let e = c.email, !e.isEmpty {
                    drawIndentedLine("Email: \(e)")
                }
                if let a = c.address, !a.isEmpty {
                    drawIndentedLine("Address: \(a)")
                }
                drawSpacing(4)
            }
        }

        func drawFooterNote() {
            let text = "DocPup helps organize pet health information. It is not for diagnosis and does not replace a licensed veterinarian."
            let font = UIFont.systemFont(ofSize: 8.5, weight: .regular)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: PetPDFExportService.mutedColor]
            let attributed = NSAttributedString(string: text, attributes: attrs)
            paginateIfNeeded(for: attributed, width: contentWidth, bottomSlop: 8)
            let maxH = pageBottom - margin - cursorY
            let box = CGRect(x: margin, y: cursorY, width: contentWidth, height: min(maxH, 52))
            let h = drawAttributed(attributed, in: box)
            cursorY += h + 4
        }

        private func paginateIfNeeded(for attributed: NSAttributedString, width: CGFloat, bottomSlop: CGFloat) {
            let needed = ceil(
                attributed.boundingRect(
                    with: CGSize(width: width, height: .greatestFiniteMagnitude),
                    options: [.usesLineFragmentOrigin, .usesFontLeading],
                    context: nil
                ).height
            )
            let remaining = pageBottom - margin - cursorY - bottomSlop
            if needed > max(remaining, 0) {
                beginPage()
            }
        }

        /// Returns drawn height.
        @discardableResult
        private func drawAttributed(_ attributed: NSAttributedString, in rect: CGRect) -> CGFloat {
            let maxSize = CGSize(width: rect.width, height: rect.height)
            let bounds = attributed.boundingRect(with: maxSize, options: [.usesLineFragmentOrigin, .usesFontLeading], context: nil)
            let drawRect = CGRect(x: rect.minX, y: rect.minY, width: rect.width, height: ceil(bounds.height))
            attributed.draw(in: drawRect)
            return ceil(bounds.height)
        }
    }
}
