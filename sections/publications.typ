#import "../utils.typ" as u

// #u.section_heading("Publications", extra: "Citations: 152, h-index: 5")
#u.section_heading("Publications")

#let pub(title, year, authors, journal, doi) = {
  block(width: 100%, breakable: false)[
    *#title* (#year). #authors. #box[#text(style: "italic")[#journal]].
    #if(doi != "") [#box[DOI:~#link("https://doi.org/" + doi)[#doi].]]
  ]
}

#let telo_pub = pub(
  "Long-read sequencing reveals telomere inheritance patterns from human trios",
  "2026",
  [Yuxin Zhou, #u.me, Warren A Cheung, Isabelle Thiffault, Tomi Pastinen, Guillaume Bourque],
  "Nature Communications",
  "10.1038/s41467-026-78944-5"
)

#let strkit_pub = pub(
  "Read-level genotyping of short tandem repeats using long reads and single-nucleotide variation with STRkit",
  "2026",
  [#u.me, Tomi Pastinen, Guillaume Bourque],
  [Genome Research],
  "10.1101/gr.280766.125"
)

#let snipe_pub = pub(
  "Enhancing metabarcoding of freshwater biotic communities: a new online tool for primer selection and exploring data from 14 primer pairs",
  "2024",
  [Orianne Tournayre, Haolun Tian, #u.me, Matthew JS Windle, Sheldon Lambert, Jennipher Carter, Zhengxin Sun, Jeff Ridal, Yuxiang Wang, Brian F Cumming, Shelley E Arnott, Stephen C Lougheed],
  "Environmental DNA",
  "10.1002/edn3.590"
)

#let epivar_pub = pub(
  "EpiVar Browser: advanced exploration of epigenomics data under controlled access",
  "2024",
  [#u.me, Hanshi Liu, Katherine A Aracena, Romain Grégoire, Alain Pacis, Tomi Pastinen, Luis B Barreiro, Yann Joly, David Bujold, Guillaume Bourque],
  "Bioinformatics",
  "10.1093/bioinformatics/btae136"
)

#let submitted_pubs = (
  // pub(
  //   "The BQC19 cohort: large scale, in-depth, multi-omics characterisation of Quebec COVID-19 patients",
  //   "2025",
  //   [
  //     David Bujold,
  //     Solomia Yanishevsky, Tania Schramek, Mylène Bertrand, Julie Bérubé, David Brownlee, Danielle Perley, Étienne Collette, Doris Ransy, ...,
  //     // Marzieh Ahmadi, Somayeh Askari, Ariane Boisclair, Elizabeth Caron, Shu-huang Chen, Haig Djambazian, Andrés Finzi, Robert Eveleigh, Lena Li Chun Fong, José Hector Galvez Lopez, Pouria Jandaghi, Mark Lathrop, Sally Lee, Ju-Ling Liu, Hans Markus Munter, Jiannis Ragoussis, Anne-Marie Roy, Marlon Salim Amersi, Janick St-Cyr, Paul Stretenowich, Barathy Wesley Logendra, Patrick Willett, Brennan Brouilette, Gordon Krieger, Sanjeev Lakhwani,
  //     #u.me, ...,
  //     // Julian Marinez Henao, Paul Pillot, Victor Rocheleau, Ksenia Zaytseva, Michaël Chassé, Simon Décary, Emilia Liana Falcone, Pascale Léon, Daniel Kaufmann, Alexandre Montpetit, Vincent Mooser, Alain Piché, Christel Renoux, J. Brent Richards, Karine Tremblay, Sze Man Tse, Ma'n Zawati,
  //     Madelaine Durand, Simon Rousseau, Daniel Auld, Guillaume Bourque],
  //   [Under review in _Scientific Data_],
  //   ""
  // ),
  pub(
    "Insights on macrosynteny, ′rebel′ genes, and a new sex-linked region in anurans from comparative genomics and a new chromosome-level genome for the western chorus frog",
    "2024",
    [Ying Chen, #u.me, Zhengxin Sun, Jeffrey Ethier, Vance L Trudeau, Stephen C Lougheed],
    "BioRxiv preprint",
    "10.1101/2024.10.27.620512"
  ),
)

#let pubs = (
  telo_pub,
  pub(
    "TEExplorer: a web portal to investigate TE-epigenome associations across human cell types",
    "2026",
    [Jeffrey Hyacinthe, #u.me, Guillaume Bourque],
    "BMC Genomics",
    "10.1186/s12864-026-13215-7"
  ),
  strkit_pub,
  snipe_pub,
  epivar_pub,
  pub(
    "Epigenetic variation impacts individual differences in the transcriptional response to influenza infection",
    "2024",
    [Katherine A Aracena, Yen-Lung Lin, Kaixuan Luo, Alain Pacis, Saideep Gona, Zepeng Mu, Vania Yotova, Renata Sindeaux, Albena Pramatarova, Marie-Michelle Simon, Xun Chen, Cristian Groza, #u.me, Romain Grégoire, David Brownlee, Yang Li, Xin He, David Bujold, Tomi Pastinen, Guillaume Bourque, Luis B Barreiro],
    "Nature Genetics",
    "10.1038/s41588-024-01668-z"
  ),
  pub(
    "baRcodeR: An open‐source R package for sample labelling",
    "2020",
    [Yihan Wu, #u.me, Stephen C Lougheed, Kristy Moniz, Virginia K Walker, Robert I Colautti],
    "Methods in Ecology and Evolution",
    "10.1111/2041-210X.13405"
  ),
  pub(
    "Genome-wide microhomologies enable precise template-free editing of biologically relevant deletion mutations",
    "2019",
    [Janin Grajcarek, Jean Monlong, Yoko Nishinaka-Arai, Michiko Nakamura, Miki Nagai, Shiori Matsuo, #u.me, Hidetoshi Sakurai, Megumu K Saito, Guillaume Bourque, Knut Woltjen],
    "Nature Communications",
    "10.1038/s41467-019-12829-8"
  )
)

=== Submitted & In Preprint

#enum(
  tight: false,
  numbering: n => [#{(submitted_pubs.len() + pubs.len()) + 1 - n}.],
  ..submitted_pubs
)

=== Peer-Reviewed Journal Articles

#enum(
  tight: false,
  numbering: n => [#{pubs.len() + 1 - n}.],
  ..pubs
)

=== Other Publications

- #pub(
    "An Overview and Guide to Environmental DNA Protocols and Workflows", "2025",
    [Orianne Tournayre, Haolun (Allen) Tian, Stafford "Rotehrá:kwas" Maracle, #u.me, Stephen C Lougheed],
    "ReadTheDocs",
    "10.5281/zenodo.13421371"
  )
