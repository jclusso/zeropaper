# Roo 4 finds each sheet by checking that a file in the workbook ends with the
# listed path. "./worksheets/sheet1.xml" is a valid path but no file name ends
# with it, so the whole workbook fails to open. Drop the leading "./".
module RooSheetPaths
  private
    def extract_worksheet_rels(...)
      super.transform_values { |target| target&.delete_prefix("./") }
    end
end

Roo::Excelx.prepend(RooSheetPaths)
