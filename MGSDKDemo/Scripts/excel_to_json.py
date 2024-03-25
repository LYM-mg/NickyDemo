import csv
import pprint
import json
import argparse
import os
import re
# Check if user installed package `pandas`
# throw error if user did not
try:
    import pandas as pd
except ImportError as e:
    raise ImportError("Please run 'pip3 install pandas --user' to install pip package 'pandas'")
# MARK: - Configurable constants
#omit_columns = ['Concatenated', 'Count-Console', 'Found in AA?',
               # 'Found in Console?', 'Count-AA','Event','Method',
               # 'Event Details','Page - [Name of the screen]']
omit_columns = []
header_row_in_xlxs = 3
tag_start_rows = 5
spec_sheet_name_in_xlxs = "Spec"
parser = argparse.ArgumentParser()
def file_choices(choices, fname):
    ext = os.path.splitext(fname)[1][1:]
    if ext not in choices:
       parser.error("File doesn't end with one of {}".format(choices))
    return fname
parser.add_argument('-i','--input_file_name',type = lambda s: file_choices(('xlsx'), s))
args = vars(parser.parse_args())
filename = args['input_file_name']
(output_filename, ext) = os.path.splitext(filename)
output_filename = output_filename + '.json'
pp = pprint.PrettyPrinter(indent=4)
df = pd.read_excel(filename, header=[header_row_in_xlxs], sheet_name=spec_sheet_name_in_xlxs)
df.to_csv('temp.csv', encoding='utf-8', index=False)
with open('temp.csv', 'r') as csvfile:
    reader = csv.DictReader(csvfile)
    headers = reader.fieldnames
    tags = {}
    for index,row in enumerate(reader):
        for column in row:
            if column == 'page_url':
                break
            elif column == 'tealium_event':
                pass
            else:
                omit_columns.append(column)
        # Every tag row must has a 'Method' column
        if  row ['Method']:
            tag = {}
            for column in row:
                if row[column].startswith('{') and row[column].endswith('}'):
                    # for example {en_hk | zh_hk | zh_cn}
                    # which indicates the expected values
                    tag[column] = row[column]
                elif column in omit_columns:
                    pass
                elif row[column]:
                    # if column == 'Page - [Name of the screen]':
                       # tag['page_name'] = row[column]
                   # elif column == 'Event Details':
                       # tag['tag_description'] = row[column]
                   # else:
                        tag[column] = re.sub('\.0$', '', row[column])
            # Use the `line_num` as the `key`, easier to communicate with tester based on it
            # tags[row['raw_datalayer']] = tag
            tags[str(index+tag_start_rows)] = tag
            pp.pprint(tag)
            print('\n')
    with open(output_filename, 'w') as fp:
        json.dump(tags, fp, sort_keys=False, indent=4, separators=(',', ': '))
    os.remove("temp.csv")