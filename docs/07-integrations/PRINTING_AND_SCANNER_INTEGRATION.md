# Printing, Barcode and Scanner Integration

## Scope
Support office printers, A4 document printers, configured thermal receipt printers, barcode/label printers and document scanners as selected. Browser print behavior and local hardware access vary; verify target OS/browser/device combinations.

## Printing
Generate print-ready document formats from Document service. Define paper size, margins, printable area, fonts, tray/duplex options where supported and page numbering. Preview must match printed output. Thermal template has independent width/layout rules and is not a scaled A4 PDF.

## Barcode/label
Define barcode symbology, payload, check digit, human-readable caption, printer resolution and scan verification. Patient ID, sample ID and stock batch ID are different namespaces. Do not encode unnecessary health information in a barcode.

## Scanner/document capture
Scanner integration may use OS/browser supported capture or local helper. Define file types, resolution, page count, malware scanning, OCR policy (not assumed), metadata, patient association, consent and retention. Uploaded files are untrusted input.

## Device management
Record printer model, location, driver/support matrix, default per counter and health/test page. Do not let an untrusted browser command access arbitrary LAN devices.

## Acceptance
Correct page size; no clipping; long multi-page document; readable barcode; correct patient/sample association; supported printer matrix; upload security; retry and operator-visible printer errors.
