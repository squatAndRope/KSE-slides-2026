New data, same tools: `grep`, pipes, `cut`, `sort`, `uniq`, `sed`, `>` and a script.

## Setup · the data 🧬

Run this cell once. It creates `bash-practice/proteins.fasta`: 10 sequences from 4 species, some of them on several lines.

```code
%%bash
mkdir -p bash-practice/results bash-practice/scripts
cat > bash-practice/proteins.fasta << 'EOF'
>p01 Homo sapiens TP53 tumour suppressor
ATGGAGGAGCCGCAGTCAGATCCTAGCGTCGAGCCCCCTCTGAGTCAGGAAACATTTTCAGACCTATGGAAA
CTACTTCCTGAAAACAACGTTCTG
>p02 Homo sapiens BRCA2 DNA repair
ATGCCTATTGGATCCAAAGAGAGGCCAACATTTTTTGAAATTTTTAAGACACGCTGCAACAAAGCAGAT
>p03 Mus musculus Trp53 tumour suppressor
ATGACTGCCATGGAGGAGTCACAGTCGGATATCAGCCTCGAGCTCCCTCTGAGCCAGGAGACATTTTCA
GGCTTATGGAAACTACTTCCTCCAGAAGATATCCTGCCATCA
>p04 Danio rerio tp53 tumour suppressor
ATGGCGCAAAACGACAGCCAAGAGTTCGCGGAGCTCTGGGAGAAGAATTTAATTATTCAGCCCCCAGGT
>p05 Homo sapiens INS insulin
ATGGCCCTGTGGATGCGCCTCCTGCCCCTGCTGGCGCTGCTGGCCCTCTGGGGACCTGACCCAGCCGCA
>p06 Mus musculus Ins2 insulin
ATGGCCCTGTGGATGCGCTTCCTGCCCCTGCTGGCCCTGCTCTTCCTCTGGGAGTCCCACCCCACCCAG
>p07 Gallus gallus INS insulin
ATGGCTCTCTGGATCCGATCACTGCCTCTTCTGGCTCTCCTTGTCTTTTCTGGCCCTGGAACCAGCTAT
>p08 Homo sapiens HBB haemoglobin beta
ATGGTGCATCTGACTCCTGAGGAGAAGTCTGCCGTTACTGCCCTGTGGGGCAAGGTGAACGTGGATGAA
GTTGGTGGTGAGGCCCTGGGCAGG
>p09 Mus musculus Hbb-bs haemoglobin beta
ATGGTGCACCTGACTGATGCTGAGAAGGCTGCTGTCTCTTGCCTGTGGGGAAAGGTGAACTCCGATGAA
>p10 Gallus gallus HBB haemoglobin beta
ATGGTGCACTGGACTGCTGAGGAGAAGCAGCTCATCACCGGCCTCTGGGGCAAGGTCAATGTGGCCGAA
EOF
ls -l bash-practice
```

## Task 1 · Count 🔢

1. How many sequences are in `proteins.fasta`?
2. How many lines are **not** headers? Why is it more than the number of sequences?
3. How many sequences are from *Homo sapiens*?

```code
%%bash
cd bash-practice
...
```

✍️ Answers: 1. … 2. … 3. …

## Task 2 · Save the headers 💾

Save all header lines to `results/headers.txt`, then append the line `# end of list` to the same file **without** deleting what is there.

```code
%%bash
cd bash-practice
...
cat results/headers.txt
```

```code
%%bash
# ✅ Check
cd bash-practice
[ "$(wc -l < results/headers.txt)" -eq 11 ] && echo "✅ 11 lines" || echo "❌ expected 10 headers + 1 extra line"
```

## Task 3 · A pipeline 🔗

Using one pipe (`grep | cut | sort | uniq -c | sort -nr`), answer:

1. How many sequences per **species**? (fields 2 and 3)
2. How many sequences per **gene family**? The family is everything from field 5 to the end of the header: `cut -d " " -f 5-` (note the `-` after 5!)

```code
%%bash
cd bash-practice
...
```

## Task 4 · DNA → RNA, but not the headers 🔁

Write the RNA version of the file (every `T` → `U`, **only on sequence lines**) to `results/proteins_rna.fasta`.

```code
%%bash
cd bash-practice
...
head -n 4 results/proteins_rna.fasta
```

```code
%%bash
# ✅ Check
cd bash-practice
grep -v ">" results/proteins_rna.fasta | grep -q "T" && echo "❌ there is still a T in a sequence line" || echo "✅ no T in sequences"
grep ">" results/proteins_rna.fasta | grep -q "TP53" && echo "✅ headers untouched" || echo "❌ headers changed (TP53 became UP53?)"
```

## Task 5 · A script with an argument 📜

Write `scripts/species_report.sh` that takes a FASTA file **and** a species name and prints:

```
proteins.fasta: 4 sequences from Homo sapiens
```

Use `$1` and `$2`, and quotes around them (the species name has a space!).

```code
%%bash
cd bash-practice
cat > scripts/species_report.sh << 'EOF'
#!/bin/bash
...
EOF
bash scripts/species_report.sh proteins.fasta "Homo sapiens"
bash scripts/species_report.sh proteins.fasta "Gallus gallus"
```

```code
%%bash
# ✅ Check
cd bash-practice
out=$(bash scripts/species_report.sh proteins.fasta "Mus musculus")
echo "$out" | grep -q "3" && echo "✅ $out" || echo "❌ got: $out"
```

💡 **Bonus:** if `$2` is empty, print `Usage: species_report.sh <fasta> <species>` and stop with `exit 1`.
