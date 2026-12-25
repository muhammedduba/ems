import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/widgets.dart';
import 'report.dart';
import 'pdf_api.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sf;

class PdfReportApi {
  static Future<File> generate2(Report report) async {
    final sf.PdfDocument document = sf.PdfDocument();

    document.pageSettings.size = sf.PdfPageSize.a4;
    final sf.PdfPage titlePage = document.pages.add();
    //Draw text
    titlePage.graphics.drawString(
        'PDF Succinctly', sf.PdfStandardFont(sf.PdfFontFamily.timesRoman, 30),
        bounds: Rect.fromLTWH(0, 60, titlePage.getClientSize().width,
            titlePage.getClientSize().height),
        format: sf.PdfStringFormat(alignment: sf.PdfTextAlignment.center));
    final sf.PdfStringFormat format =
        sf.PdfStringFormat(alignment: sf.PdfTextAlignment.center);
    titlePage.graphics.drawString(
        'By\nRyan Hodson',
        sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 16,
            style: sf.PdfFontStyle.bold),
        bounds: Rect.fromLTWH(0, 130, titlePage.getClientSize().width,
            titlePage.getClientSize().height),
        format: format);
    titlePage.graphics.drawString('Foreword by Daniel Jebaraj',
        sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 20),
        bounds: Rect.fromLTWH(0, 220, titlePage.getClientSize().width,
            titlePage.getClientSize().height),
        format: format);

    final sf.PdfSection section = document.sections!.add();
    final sf.PdfPage contentPage = section.pages.add();
    _addParagraph(contentPage, 'Table of Contents',
        Rect.fromLTWH(20, 60, 495, contentPage.getClientSize().height), true,
        mainTitle: true);
    //Create a header template and draw a text.
    final sf.PdfPageTemplateElement headerElement = sf.PdfPageTemplateElement(
        const Rect.fromLTWH(0, 0, 515, 50), contentPage);
    headerElement.graphics.setTransparency(0.6);
    headerElement.graphics.drawString(
        'PDF Succinctly', sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 10),
        bounds: const Rect.fromLTWH(0, 0, 515, 50),
        format: sf.PdfStringFormat(
            alignment: sf.PdfTextAlignment.right,
            lineAlignment: sf.PdfVerticalAlignment.middle));
    headerElement.graphics
        .drawLine(sf.PdfPens.gray, const Offset(0, 49), const Offset(515, 49));
    section.template.top = headerElement;
    //Create a footer template and draw a text.
    final sf.PdfPageTemplateElement footerElement = sf.PdfPageTemplateElement(
        const Rect.fromLTWH(0, 0, 515, 50), contentPage);
    footerElement.graphics.setTransparency(0.6);
    sf.PdfCompositeField(
        text: 'Page {0} of {1}',
        fields: <sf.PdfAutomaticField>[
          sf.PdfPageNumberField(brush: sf.PdfBrushes.black),
          sf.PdfPageCountField(brush: sf.PdfBrushes.black)
        ]).draw(footerElement.graphics, const Offset(450, 35));
    section.template.bottom = footerElement;
    //Add a new PDF page
    final sf.PdfPage page = document.pages.add();
    final Size pageSize = page.getClientSize();
    //Draw string.
    //Draw text
    sf.PdfLayoutResult result = _addParagraph(
        page, 'Introduction', Rect.fromLTWH(20, 25, 495, pageSize.height), true,
        mainTitle: true);
    //Add to table of content
    sf.PdfLayoutResult tableContent = _addTableOfContents(
        contentPage,
        'Introduction',
        Rect.fromLTWH(20, 110, 470, result.page.getClientSize().height),
        true,
        4,
        20,
        result.bounds.top,
        result.page);
    //Add bookmark
    _addBookmark(page, 'Introduction', result.bounds.topLeft, doc: document);
    result = _addParagraph(
        result.page,
        "Adobe Systems Incorporated's Portable Document Format (PDF) is the de facto standard for the accurate, reliable, and platform-independent representation of a paged document. It's the only universally accepted file format that allows pixel-perfect layouts. In addition, PDF supports user interaction and collaborative workflows that are not possible with printed documents.\n\nPDF documents have been in widespread use for years, and dozens of free and commercial PDF readers, editors, and libraries are readily available. However, despite this popularity, it's still difficult to find a succinct guide to the native PDF format. Understanding the internal workings of a PDF makes it possible to dynamically generate PDF documents. For example, a web server can extract information from a database, use it to customize an invoice, and serve it to the customer on the fly.",
        Rect.fromLTWH(20, result.bounds.bottom + 20, 495, pageSize.height),
        false);
    result = _addParagraph(
        result.page,
        'The PDF Standard',
        Rect.fromLTWH(20, result.bounds.bottom + 25, 495, pageSize.height),
        true);
    tableContent = _addTableOfContents(
        tableContent.page,
        'The PDF Standard',
        Rect.fromLTWH(20, tableContent.bounds.bottom, 470,
            result.page.getClientSize().height),
        false,
        4,
        20,
        result.bounds.top,
        result.page);
    _addBookmark(result.page, 'The PDF Standard', result.bounds.topLeft,
        doc: document);
    result = _addParagraph(
        result.page,
        'The PDF format is an open standard maintained by the International Organization for Standardization. The official specification is defined in ISO 32000-1:2008, but Adobe also provides a free, comprehensive guide called PDF Reference, Sixth Edition, version 1.7.',
        Rect.fromLTWH(20, result.bounds.bottom + 20, 495, pageSize.height),
        false);
    result = _addParagraph(
        result.page,
        'Chapter 1 Conceptual Overview',
        Rect.fromLTWH(20, result.bounds.bottom + 25, 495, pageSize.height),
        true,
        mainTitle: true);
    tableContent = _addTableOfContents(
        tableContent.page,
        'Chapter 1 Conceptual Overview',
        Rect.fromLTWH(20, tableContent.bounds.bottom, 470,
            result.page.getClientSize().height),
        true,
        4,
        20,
        result.bounds.top,
        result.page);
    final sf.PdfBookmark standardBookmark = _addBookmark(
        result.page, 'Chapter 1 Conceptual Overview', result.bounds.topLeft,
        doc: document);
    result = _addParagraph(
        result.page,
        "We'll begin with a conceptual overview of a simple PDF document. This chapter is designed to be a brief orientation before diving in and creating a real document from scratch.\nA PDF file can be divided into four parts: a header, body, cross-reference table, and trailer. The header marks the file as a PDF, the body defines the visible document, the cross-reference table lists the location of everything in the file, and the trailer provides instructions for how to start reading the file.",
        Rect.fromLTWH(20, result.bounds.bottom + 20, 495, pageSize.height),
        false);
    final sf.PdfPage page2 = document.pages.add();
    result = _addParagraph(
        page2,
        'Every PDF file must have these four components.',
        Rect.fromLTWH(20, 620, 495, page2.getClientSize().height),
        false);
    result = _addParagraph(document.pages.add(), 'Header',
        Rect.fromLTWH(20, 15, 495, pageSize.height), true);
    tableContent = _addTableOfContents(
        tableContent.page,
        'Header',
        Rect.fromLTWH(20, tableContent.bounds.bottom, 470,
            result.page.getClientSize().height),
        false,
        6,
        20,
        result.bounds.top,
        result.page);
    _addBookmark(result.page, 'Header', result.bounds.topLeft,
        bookmark: standardBookmark);
    result = _addParagraph(
        result.page,
        'The header is simply a PDF version number and an arbitrary sequence of binary data. The binary data prevents naïve applications from processing the PDF as a text file. This would result in a corrupted file, since a PDF typically consists of both plain text and binary data (e.g., a binary font file can be directly embedded in a PDF).',
        Rect.fromLTWH(20, result.bounds.bottom + 20, 495, pageSize.height),
        false);
    result = _addParagraph(
        result.page,
        'Body',
        Rect.fromLTWH(20, result.bounds.bottom + 25, 495, pageSize.height),
        true);
    tableContent = _addTableOfContents(
        tableContent.page,
        'Body',
        Rect.fromLTWH(20, tableContent.bounds.bottom, 470,
            result.page.getClientSize().height),
        false,
        6,
        20,
        result.bounds.top,
        result.page);
    _addBookmark(result.page, 'Body', result.bounds.topLeft,
        bookmark: standardBookmark);
    result = _addParagraph(
        result.page,
        'The body of a PDF contains the entire visible document. The minimum elements required in a valid PDF body are:\n\n1. A page tree \n2. Pages \n3. Resources \n4. Content \n5. The catalog \n\nThe page tree serves as the root of the document. In the simplest case, it is just a list of the pages in the document. Each page is defined as an independent entity with metadata (e.g., page dimensions) and a reference to its resources and content, which are defined separately. Together, the page tree and page objects create the "paper" that composes the document.\n\nResources are objects that are required to render a page. For example, a single font is typically used across several pages, so storing the font information in an external resource is much more efficient. A content object defines the text and graphics that actually show up on the page. Together, content objects and resources define the appearance of an individual page.\nFinally, the document\'s catalog tells applications where to start reading the document. Often, this is just a pointer to the root page tree.',
        Rect.fromLTWH(20, result.bounds.bottom + 20, 495, pageSize.height),
        false);
    return saveDocument2(name: 'my_report.pdf', pdf: document);
  }

  static Future<File> saveDocument2({
    required String name,
    required sf.PdfDocument pdf,
  }) async {
    final bytes = await pdf.save();

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$name');

    await file.writeAsBytes(bytes);

    return file;
  }

  static sf.PdfLayoutResult _addParagraph(
      sf.PdfPage page, String text, Rect bounds, bool isTitle,
      {bool mainTitle = false}) {
    return sf.PdfTextElement(
            text: text,
            font: sf.PdfStandardFont(
                sf.PdfFontFamily.helvetica,
                isTitle
                    ? mainTitle
                        ? 24
                        : 18
                    : 13,
                style: (isTitle && !mainTitle)
                    ? sf.PdfFontStyle.bold
                    : sf.PdfFontStyle.regular),
            format: mainTitle
                ? sf.PdfStringFormat(alignment: sf.PdfTextAlignment.center)
                : sf.PdfStringFormat(alignment: sf.PdfTextAlignment.justify))
        .draw(
            page: page,
            bounds: Rect.fromLTWH(
                bounds.left, bounds.top, bounds.width, bounds.height))!;
  }

  static sf.PdfBookmark _addBookmark(sf.PdfPage page, String text, Offset point,
      {sf.PdfDocument? doc, sf.PdfBookmark? bookmark, sf.PdfColor? color}) {
    sf.PdfBookmark book;
    if (doc != null) {
      book = doc.bookmarks.add(text);
      book.destination = sf.PdfDestination(page, point);
    } else {
      book = bookmark!.add(text);
      book.destination = sf.PdfDestination(page, point);
    }
    book.color = color ?? sf.PdfColor(0, 0, 0);
    return book;
  }

  static sf.PdfLayoutResult _addTableOfContents(
      sf.PdfPage page,
      String text,
      Rect bounds,
      bool isTitle,
      int pageNo,
      double x,
      double y,
      sf.PdfPage destPage) {
    final sf.PdfFont font = sf.PdfStandardFont(sf.PdfFontFamily.helvetica, 13,
        style: isTitle ? sf.PdfFontStyle.bold : sf.PdfFontStyle.regular);
    page.graphics.drawString(pageNo.toString(), font,
        bounds:
            Rect.fromLTWH(480, bounds.top + 5, bounds.width, bounds.height));
    final sf.PdfDocumentLinkAnnotation annotation =
        sf.PdfDocumentLinkAnnotation(
            Rect.fromLTWH(
                isTitle ? bounds.left : bounds.left + 20,
                bounds.top - 45,
                isTitle ? bounds.width : bounds.width - 20,
                font.height),
            sf.PdfDestination(destPage, Offset(x, y)));
    annotation.border.width = 0;
    page.annotations.add(annotation);
    String str = text + ' ';
    final num value = isTitle
        ? font.measureString(text).width.round() + 20
        : font.measureString(text).width.round() + 40;
    for (num i = value; i < 470;) {
      str = str + '.';
      i = i + 3.6140000000000003;
    }
    return sf.PdfTextElement(text: str, font: font).draw(
        page: page,
        bounds: Rect.fromLTWH(isTitle ? bounds.left : bounds.left + 20,
            bounds.top + 5, bounds.width, bounds.height))!;
  }

  static Future<File> generate(Report report) async {
    final pdf = Document();
    pdf.addPage(MultiPage(
      build: (context) => [
        buildHeader(report),
        SizedBox(height: 3 * PdfPageFormat.cm),
        buildReportInfo(report.info),
      ],
      footer: (context) => buildFooter(report),
    ));

    return PdfApi.saveDocument(name: 'my_report.pdf', pdf: pdf);
  }

  static Widget buildHeader(Report report) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              buildTitle(report),
            ],
          ),
          //SizedBox(height: 1 * PdfPageFormat.cm),
        ],
      );

  static Widget buildReportInfo(ReportInfo info) {
    final image = pw.MemoryImage(
      File('assets/images/eco_build_logo.png').readAsBytesSync(),
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Image(image),
      SizedBox(height: 0.8 * PdfPageFormat.cm),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(info.description),
          SizedBox(height: 0.8 * PdfPageFormat.cm),
          Text(
            " " + info.username,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      SizedBox(height: 0.8 * PdfPageFormat.cm),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(info.description2),
          SizedBox(height: 0.8 * PdfPageFormat.cm),
          Text(
            " " + info.date.toString(),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      SizedBox(height: 0.8 * PdfPageFormat.cm),
    ]);
  }

  static Widget buildTitle(Report report) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ' Welcome To',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Text(
                " " + report.info.username,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.normal),
              ),
            ],
          ),
          SizedBox(height: 0.8 * PdfPageFormat.cm),
        ],
      );

  static Widget buildFooter(Report report) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Divider(),
          SizedBox(height: 2 * PdfPageFormat.mm),
          buildSimpleText(title: '', value: report.footer.Info),
          SizedBox(height: 1 * PdfPageFormat.mm),
        ],
      );

  static buildSimpleText({
    required String title,
    required String value,
  }) {
    final style = TextStyle(fontWeight: FontWeight.bold);

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        Text(title, style: style),
        SizedBox(width: 2 * PdfPageFormat.mm),
        Text(value),
      ],
    );
  }

  static buildText({
    required String title,
    required String value,
    double width = double.infinity,
    TextStyle? titleStyle,
    bool unite = false,
  }) {
    final style = titleStyle ?? TextStyle(fontWeight: FontWeight.bold);

    return Container(
      width: width,
      child: Row(
        children: [
          Expanded(child: Text(title, style: style)),
          Text(value, style: unite ? style : null),
        ],
      ),
    );
  }
}
