%! TEX program = xelatex
\documentclass[11pt,a4paper]{article}

\usepackage{fontspec}
\setmainfont{Poppins}[
  UprightFont    = *-Regular,
  BoldFont       = *-Bold,
  ItalicFont     = *-Italic,
  BoldItalicFont = *-BoldItalic,
  Path           = /usr/share/fonts/truetype/google-fonts/,
  Extension      = .ttf
]
\usepackage{unicode-math}
\usepackage[a4paper, top=2cm, bottom=2cm, left=1.8cm, right=1.8cm, columnsep=1.2cm]{geometry}
\usepackage{multicol}
\usepackage[dvipsnames,svgnames,table]{xcolor}

\definecolor{jambblue}{HTML}{1A237E}
\definecolor{accentgreen}{HTML}{00695C}
\definecolor{accentorange}{HTML}{E65100}
\definecolor{accentpurple}{HTML}{4A148C}
\definecolor{accentred}{HTML}{B71C1C}
\definecolor{sectionbg1}{HTML}{E8EAF6}
\definecolor{sectionbg2}{HTML}{E0F2F1}
\definecolor{sectionbg3}{HTML}{FFF3E0}
\definecolor{sectionbg4}{HTML}{F3E5F5}
\definecolor{sectionbg5}{HTML}{FCE4EC}
\definecolor{hackbg}{HTML}{F1F8E9}
\definecolor{hackborder}{HTML}{558B2F}
\definecolor{trapbg}{HTML}{FFF3E0}
\definecolor{trapborder}{HTML}{E65100}
\definecolor{answerbg}{HTML}{E8F5E9}
\definecolor{answerborder}{HTML}{2E7D32}

\usepackage{tcolorbox}
\tcbuselibrary{skins, breakable, most}
\usepackage{tikz}
\usepackage{amsmath, amssymb}
\usepackage{enumitem}
\usepackage{parskip}
\usepackage{microtype}
\setlength{\parindent}{0pt}
\setlength{\parskip}{3pt}

% Answer inline box
\newcommand{\ans}[2]{%
  \vspace{3pt}
  \begin{tcolorbox}[enhanced, colback=answerbg, colframe=answerborder,
    boxrule=0.8pt, arc=3pt, left=7pt, right=6pt, top=3pt, bottom=3pt, breakable]
  {\color{answerborder}\small\bfseries Answer: #1}\\[-1pt]
  {\color{black!75}\small\itshape #2}
  \end{tcolorbox}
  \vspace{4pt}
}

% Question environment
\newenvironment{qblock}{%
  \vspace{4pt}
  \small
}{\vspace{2pt}}

% Section banner (topic divider)
\newcounter{seccnt}
\newcommand{\topicbanner}[1]{%
  \vspace{6pt}
  \begin{tcolorbox}[enhanced, colback=jambblue, colframe=jambblue, arc=5pt,
    boxrule=0pt, left=10pt, right=10pt, top=5pt, bottom=5pt]
  {\color{white}\small\bfseries #1}
  \end{tcolorbox}
  \vspace{2pt}
}

\begin{document}
\pagestyle{empty}

% TITLE BANNER
\begin{tcolorbox}[enhanced, colback=jambblue, colframe=jambblue, arc=8pt,
  boxrule=0pt, left=14pt, right=14pt, top=12pt, bottom=12pt]
\begin{center}
  {\color{white}\LARGE\bfseries UNIPORT POST-UTME MOCK EXAMINATION}\\[5pt]
  {\color{white!80!jambblue}\normalsize Biology --- 101 Predicted Questions with Answers \& Explanations}
\end{center}
\end{tcolorbox}

\vspace{8pt}
\begin{multicols}{2}

\topicbanner{SECTION I: CELL BIOLOGY \& BIOCHEMISTRY}

\begin{qblock}
\textbf{1.} The organelle responsible for aerobic respiration and the generation of ATP in a living cell is the:\\
A. Nucleus \quad B. Ribosome \quad C. Mitochondrion \quad D. Golgi body
\end{qblock}
\ans{C. Mitochondrion}{It is the powerhouse of the cell where cellular respiration occurs.}

\begin{qblock}
\textbf{2.} Which of the following elements is a micro-nutrient (trace element) required by plants?\\
A. Nitrogen \quad B. Phosphorus \quad C. Potassium \quad D. Zinc
\end{qblock}
\ans{D. Zinc}{N, P, and K are macronutrients needed in large quantities.}

\begin{qblock}
\textbf{8.} The breakdown of glucose to pyruvic acid during cellular respiration is known as:\\
A. Krebs cycle \quad B. Glycolysis \quad C. Electron transport \quad D. Fermentation
\end{qblock}
\ans{B. Glycolysis}{This occurs in the cytoplasm and does not require oxygen.}

\begin{qblock}
\textbf{12.} The accumulation of lactic acid in mammalian muscles during vigorous exercise is a result of:\\
A. Aerobic respiration \quad B. Anaerobic respiration \quad C. Excessive sweating \quad D. Muscle tear
\end{qblock}
\ans{B. Anaerobic respiration}{When oxygen supply is insufficient, glucose is broken down anaerobically into lactic acid.}

\begin{qblock}
\textbf{16.} The cell wall of fungi is primarily made up of:\\
A. Cellulose \quad B. Chitin \quad C. Peptidoglycan \quad D. Lignin
\end{qblock}
\ans{B. Chitin}{Plant cell walls are made of cellulose; fungal cell walls are made of chitin.}

\begin{qblock}
\textbf{39.} A group of cells that are similar in structure and perform the same function is called a:\\
A. System \quad B. Tissue \quad C. Organ \quad D. Colony
\end{qblock}
\ans{B. Tissue}{e.g., muscle tissue, xylem tissue.}

\begin{qblock}
\textbf{41.} The pigment responsible for skin and hair colour, which also protects against UV radiation, is:\\
A. Haemoglobin \quad B. Melanin \quad C. Carotene \quad D. Chlorophyll
\end{qblock}
\ans{B. Melanin}{Produced by melanocytes in the epidermis.}

\begin{qblock}
\textbf{44.} The specific reagent used to test for the presence of starch in a leaf is:\\
A. Benedict's solution \quad B. Biuret reagent \quad C. Ethanol \quad D. Iodine solution
\end{qblock}
\ans{D. Iodine solution}{It turns blue-black in the presence of starch.}

\begin{qblock}
\textbf{45.} When a plant cell is placed in a hypertonic solution, it loses water and shrinks. This process is called:\\
A. Osmosis \quad B. Plasmolysis \quad C. Turgidity \quad D. Haemolysis
\end{qblock}
\ans{B. Plasmolysis}{The cell membrane pulls away from the cell wall.}

\begin{qblock}
\textbf{94.} Fungi store their carbohydrate reserves mainly as:\\
A. Starch \quad B. Cellulose \quad C. Glycogen \quad D. Glucose
\end{qblock}
\ans{C. Glycogen}{Animals and fungi store carbs as glycogen, while plants store it as starch.}

\topicbanner{SECTION II: PLANT BIOLOGY}

\begin{qblock}
\textbf{3.} In a dicotyledonous stem, the zone of actively dividing cells responsible for secondary growth is the:\\
A. Phloem \quad B. Xylem \quad C. Cambium \quad D. Cortex
\end{qblock}
\ans{C. Cambium}{Cambium cells divide to produce secondary xylem and secondary phloem, increasing the plant's girth.}

\begin{qblock}
\textbf{11.} A true fruit develops from the:\\
A. Receptacle \quad B. Ovule \quad C. Ovary \quad D. Calyx
\end{qblock}
\ans{C. Ovary}{After fertilization, the ovary swells to become the fruit, while the ovule becomes the seed.}

\begin{qblock}
\textbf{17.} The bending of a plant shoot towards a unilateral source of light is an example of:\\
A. Positive geotropism \quad B. Negative phototropism \quad C. Positive phototropism \quad D. Thigmotropism
\end{qblock}
\ans{C. Positive phototropism}{Auxins accumulate on the shaded side, causing it to grow faster and bend the shoot toward the light.}

\begin{qblock}
\textbf{18.} The part of a seed that grows into the shoot system of a plant is the:\\
A. Radicle \quad B. Cotyledon \quad C. Plumule \quad D. Endosperm
\end{qblock}
\ans{C. Plumule}{The radicle grows into the root system.}

\begin{qblock}
\textbf{21.} An underground stem that swells to store food, such as a yam, is called a:\\
A. Rhizome \quad B. Corm \quad C. Bulb \quad D. Tuber
\end{qblock}
\ans{D. Tuber}{Yam is a stem tuber; potato is also a stem tuber.}

\begin{qblock}
\textbf{26.} Which type of germination is characterized by the cotyledons remaining below the soil surface?\\
A. Epigeal \quad B. Hypogeal \quad C. Radical \quad D. Apical
\end{qblock}
\ans{B. Hypogeal}{Maize exhibits hypogeal germination; beans exhibit epigeal germination where cotyledons emerge above ground.}

\begin{qblock}
\textbf{34.} Root nodules of leguminous plants harbour bacteria that:\\
A. Cause root rot \quad B. Fix atmospheric nitrogen \quad C. Absorb water \quad D. Promote transpiration
\end{qblock}
\ans{B. Fix atmospheric nitrogen}{Rhizobium bacteria convert nitrogen into nitrates the plant can use.}

\begin{qblock}
\textbf{35.} A fruit that splits open along two sutures to release its seeds is a:\\
A. Berry \quad B. Legume \quad C. Drupe \quad D. Capsule
\end{qblock}
\ans{B. Legume}{Also known as a pod; examples include beans and cowpeas.}

\begin{qblock}
\textbf{42.} Which of the following plants reproduces by spores and lacks true roots, stems, and leaves?\\
A. Ferns \quad B. Pines \quad C. Mosses \quad D. Maize
\end{qblock}
\ans{C. Mosses}{They are Bryophytes. Ferns have true stems and roots.}

\begin{qblock}
\textbf{61.} A fruit that forms without the fertilization of an ovum is described as:\\
A. True fruit \quad B. Parthenocarpic fruit \quad C. Aggregate fruit \quad D. Multiple fruit
\end{qblock}
\ans{B. Parthenocarpic fruit}{Such fruits are typically seedless, e.g., cultivated bananas.}

\begin{qblock}
\textbf{63.} An example of a plant exhibiting positive geotropism is the:\\
A. Shoot growing upwards \quad B. Root growing downwards \quad C. Leaf turning to light \quad D. Tendril wrapping around a support
\end{qblock}
\ans{B. Root growing downwards}{Geotropism is growth in response to gravity.}

\begin{qblock}
\textbf{72.} Translocation in plants refers to the transport of:\\
A. Water from roots to leaves \quad B. Manufactured food from leaves to other parts \quad C. Mineral salts through the xylem \quad D. Oxygen out of the stomata
\end{qblock}
\ans{B. Manufactured food}{Carried out by the phloem tissue.}

\begin{qblock}
\textbf{73.} The male reproductive part of a flowering plant is the:\\
A. Carpel \quad B. Stamen \quad C. Stigma \quad D. Style
\end{qblock}
\ans{B. Stamen}{It consists of the anther and the filament.}

\begin{qblock}
\textbf{74.} The transfer of pollen grains from the anther to the stigma of a flower is known as:\\
A. Fertilization \quad B. Germination \quad C. Pollination \quad D. Plasmogamy
\end{qblock}
\ans{C. Pollination}{This must occur before fertilization can happen.}

\begin{qblock}
\textbf{91.} The site of light-dependent reactions of photosynthesis is the:\\
A. Stroma \quad B. Thylakoid (Grana) \quad C. Cytoplasm \quad D. Matrix
\end{qblock}
\ans{B. Thylakoid}{The light-independent reactions/Calvin cycle happen in the stroma.}

\begin{qblock}
\textbf{95.} Non-directional movement of plant parts in response to a stimulus (like touch) is called:\\
A. Tropism \quad B. Taxis \quad C. Nastic movement \quad D. Kinesis
\end{qblock}
\ans{C. Nastic movement}{e.g., the folding of Mimosa pudica leaves when touched.}

\topicbanner{SECTION III: ANIMAL BIOLOGY \& PHYSIOLOGY}

\begin{qblock}
\textbf{4.} The excretory organ of an earthworm is the:\\
A. Flame cell \quad B. Nephridium \quad C. Malpighian tubule \quad D. Kidney
\end{qblock}
\ans{B. Nephridium}{Flame cells are for flatworms; Malpighian tubules for insects.}

\begin{qblock}
\textbf{5.} The process by which the eye lens adjusts its focal length to view objects at varying distances is called:\\
A. Binocular vision \quad B. Astigmatism \quad C. Accommodation \quad D. Refraction
\end{qblock}
\ans{C. Accommodation}{The ciliary muscles alter the shape of the lens to achieve this.}

\begin{qblock}
\textbf{9.} The main nitrogenous waste excreted by birds and insects is:\\
A. Urea \quad B. Ammonia \quad C. Uric acid \quad D. Amino acids
\end{qblock}
\ans{C. Uric acid}{It is excreted as a paste to conserve water.}

\begin{qblock}
\textbf{10.} Which part of the mammalian ear is responsible for maintaining body balance and posture?\\
A. Cochlea \quad B. Eustachian tube \quad C. Semicircular canals \quad D. Ear drum
\end{qblock}
\ans{C. Semicircular canals}{The cochlea is strictly for hearing.}

\begin{qblock}
\textbf{29.} The second cervical vertebra in mammals is known as the:\\
A. Atlas \quad B. Axis \quad C. Thoracic \quad D. Lumbar
\end{qblock}
\ans{B. Axis}{The first is the Atlas, the second is the Axis, which allows head rotation.}

\begin{qblock}
\textbf{31.} A person who cannot see distant objects clearly is suffering from:\\
A. Hypermetropia \quad B. Astigmatism \quad C. Myopia \quad D. Presbyopia
\end{qblock}
\ans{C. Myopia}{Short-sightedness; corrected using a concave lens.}

\begin{qblock}
\textbf{33.} The enzyme \textit{ptyalin} (salivary amylase) acts on:\\
A. Proteins \quad B. Lipids \quad C. Cooked starch \quad D. Cellulose
\end{qblock}
\ans{C. Cooked starch}{It breaks it down into complex sugars like maltose.}

\begin{qblock}
\textbf{37.} The digestion of fats and oils yields:\\
A. Amino acids \quad B. Glucose and fructose \quad C. Fatty acids and glycerol \quad D. Maltose
\end{qblock}
\ans{C. Fatty acids and glycerol}{Broken down by the enzyme lipase.}

\begin{qblock}
\textbf{38.} The largest digestive gland in the mammalian body is the:\\
A. Pancreas \quad B. Salivary gland \quad C. Liver \quad D. Gall bladder
\end{qblock}
\ans{C. Liver}{It produces bile, stores glycogen, and detoxifies blood.}

\begin{qblock}
\textbf{43.} A cockroach undergoes incomplete metamorphosis. The correct sequence of its life cycle is:\\
A. Egg $\to$ Larva $\to$ Pupa $\to$ Adult \quad B. Egg $\to$ Pupa $\to$ Adult \quad C. Egg $\to$ Nymph $\to$ Adult \quad D. Nymph $\to$ Pupa $\to$ Adult
\end{qblock}
\ans{C. Egg $\to$ Nymph $\to$ Adult}{Incomplete metamorphosis lacks a pupal stage.}

\begin{qblock}
\textbf{47.} The first stage of protein digestion in mammals takes place in the:\\
A. Mouth \quad B. Stomach \quad C. Duodenum \quad D. Ileum
\end{qblock}
\ans{B. Stomach}{Pepsin breaks down proteins into polypeptides.}

\begin{qblock}
\textbf{48.} The bone of the upper arm is the:\\
A. Radius \quad B. Ulna \quad C. Femur \quad D. Humerus
\end{qblock}
\ans{D. Humerus}{Femur is the thigh bone; radius/ulna are lower arm bones.}

\begin{qblock}
\textbf{54.} Mammals that lay eggs are known as:\\
A. Marsupials \quad B. Placentals \quad C. Monotremes \quad D. Primates
\end{qblock}
\ans{C. Monotremes}{Examples are the duck-billed platypus and the echidna.}

\begin{qblock}
\textbf{55.} Which of the following teeth in a human adult is primarily used for grinding and chewing?\\
A. Incisor \quad B. Canine \quad C. Premolar \quad D. Molar
\end{qblock}
\ans{D. Molar}{Incisors are for cutting; canines for tearing.}

\begin{qblock}
\textbf{70.} The structure that separates the thoracic cavity from the abdominal cavity in mammals is the:\\
A. Pleura \quad B. Pericardium \quad C. Diaphragm \quad D. Rib cage
\end{qblock}
\ans{C. Diaphragm}{It also plays a crucial role in breathing.}

\begin{qblock}
\textbf{71.} During inhalation in mammals, the diaphragm:\\
A. Relaxes and arches upward \quad B. Contracts and flattens \quad C. Expands rapidly \quad D. Remains stationary
\end{qblock}
\ans{B. Contracts and flattens}{This increases the volume of the thoracic cavity, drawing air in.}

\begin{qblock}
\textbf{76.} Which of the following joints allows movement in only one plane?\\
A. Ball and socket joint \quad B. Hinge joint \quad C. Pivot joint \quad D. Gliding joint
\end{qblock}
\ans{B. Hinge joint}{Examples are the elbow and knee joints.}

\begin{qblock}
\textbf{89.} The structure in birds used for grinding food is the:\\
A. Crop \quad B. Gizzard \quad C. Proventriculus \quad D. Cloaca
\end{qblock}
\ans{B. Gizzard}{It contains swallowed stones that help physically break down food.}

\begin{qblock}
\textbf{97.} The process of shedding the exoskeleton in insects to allow for growth is known as:\\
A. Metamorphosis \quad B. Ecdysis (Moulting) \quad C. Instar \quad D. Pupation
\end{qblock}
\ans{B. Ecdysis}{Their hard chitinous exoskeleton prevents continuous growth.}

\begin{qblock}
\textbf{98.} The organ responsible for sound production in humans is the:\\
A. Pharynx \quad B. Larynx \quad C. Trachea \quad D. Bronchus
\end{qblock}
\ans{B. Larynx}{Also known as the voice box; it contains the vocal cords.}

\begin{qblock}
\textbf{100.} The tiny air sacs in the lungs where gas exchange takes place are called:\\
A. Bronchioles \quad B. Alveoli \quad C. Pleura \quad D. Tracheoles
\end{qblock}
\ans{B. Alveoli}{They have thin walls and a rich blood supply for efficient diffusion of gases.}

\topicbanner{SECTION IV: CIRCULATORY \& EXCRETORY SYSTEMS}

\begin{qblock}
\textbf{7.} A universal donor has blood group:\\
A. A \quad B. B \quad C. AB \quad D. O
\end{qblock}
\ans{D. O}{Group O lacks antigens A and B on its red blood cells, so it will not clump when transfused into other groups.}

\begin{qblock}
\textbf{24.} The blood component directly responsible for blood clotting is:\\
A. Erythrocytes \quad B. Leucocytes \quad C. Thrombocytes (Platelets) \quad D. Plasma
\end{qblock}
\ans{C. Thrombocytes (Platelets)}{They initiate the clotting cascade to stop bleeding.}

\begin{qblock}
\textbf{28.} Blood pressure is highest in the:\\
A. Vena cava \quad B. Pulmonary artery \quad C. Aorta \quad D. Capillaries
\end{qblock}
\ans{C. Aorta}{It receives blood pumped directly from the powerful left ventricle.}

\begin{qblock}
\textbf{40.} The valve located between the right atrium and the right ventricle of the human heart is the:\\
A. Bicuspid (mitral) valve \quad B. Tricuspid valve \quad C. Semi-lunar valve \quad D. Aortic valve
\end{qblock}
\ans{B. Tricuspid valve}{The bicuspid valve is on the left side.}

\begin{qblock}
\textbf{46.} Which human blood group is considered the universal recipient?\\
A. A \quad B. B \quad C. AB \quad D. O
\end{qblock}
\ans{C. AB}{It has no antibodies against A or B antigens, so it can receive blood from any group.}

\begin{qblock}
\textbf{56.} The part of the kidney where ultrafiltration of the blood occurs is the:\\
A. Loop of Henle \quad B. Collecting duct \quad C. Bowman's capsule \quad D. Pelvis
\end{qblock}
\ans{C. Bowman's capsule}{Blood pressure forces plasma out of the glomerulus into the capsule.}

\begin{qblock}
\textbf{62.} Which blood cells are involved in the body's immune defense?\\
A. Erythrocytes \quad B. Leucocytes \quad C. Thrombocytes \quad D. Osteocytes
\end{qblock}
\ans{B. Leucocytes (White blood cells)}{They produce antibodies and engulf pathogens.}

\begin{qblock}
\textbf{69.} The main respiratory pigment in human red blood cells is:\\
A. Myoglobin \quad B. Haemocyanin \quad C. Haemoglobin \quad D. Chlorophyll
\end{qblock}
\ans{C. Haemoglobin}{It binds reversibly with oxygen to form oxyhaemoglobin.}

\begin{qblock}
\textbf{75.} Which organ in the human body is responsible for the deamination of excess amino acids?\\
A. Kidney \quad B. Liver \quad C. Spleen \quad D. Pancreas
\end{qblock}
\ans{B. Liver}{The nitrogenous part is converted into urea, which is then sent to the kidney for excretion.}

\begin{qblock}
\textbf{90.} Which blood vessel carries deoxygenated blood from the heart to the lungs?\\
A. Pulmonary vein \quad B. Aorta \quad C. Pulmonary artery \quad D. Vena cava
\end{qblock}
\ans{C. Pulmonary artery}{It is the only artery that carries deoxygenated blood.}

\topicbanner{SECTION V: NERVOUS SYSTEM \& HORMONES}

\begin{qblock}
\textbf{22.} Which part of the mammalian brain is the seat of memory, intelligence, and voluntary actions?\\
A. Cerebellum \quad B. Cerebrum \quad C. Medulla oblongata \quad D. Hypothalamus
\end{qblock}
\ans{B. Cerebrum}{It is the largest part of the brain handling conscious thought.}

\begin{qblock}
\textbf{36.} The hormone that prepares the body for ``fight or flight'' is:\\
A. Thyroxine \quad B. Adrenaline \quad C. Insulin \quad D. Testosterone
\end{qblock}
\ans{B. Adrenaline}{Secreted by the adrenal glands during emergencies.}

\begin{qblock}
\textbf{57.} The brain and spinal cord together make up the:\\
A. Peripheral Nervous System \quad B. Autonomic Nervous System \quad C. Central Nervous System \quad D. Sympathetic Nervous System
\end{qblock}
\ans{C. Central Nervous System (CNS)}{The CNS coordinates all nervous activity in the body.}

\begin{qblock}
\textbf{58.} Which neurons transmit impulses from the central nervous system to effectors (muscles/glands)?\\
A. Sensory neurons \quad B. Motor neurons \quad C. Relay neurons \quad D. Afferent neurons
\end{qblock}
\ans{B. Motor neurons}{Sensory neurons carry signals TO the brain/spinal cord.}

\begin{qblock}
\textbf{59.} The fluid that fills the anterior chamber of the human eye is the:\\
A. Vitreous humour \quad B. Aqueous humour \quad C. Tears \quad D. Retina fluid
\end{qblock}
\ans{B. Aqueous humour}{Vitreous humour fills the larger posterior chamber.}

\begin{qblock}
\textbf{60.} The primary female sex hormone responsible for secondary sexual characteristics is:\\
A. Testosterone \quad B. Prolactin \quad C. Oestrogen \quad D. Oxytocin
\end{qblock}
\ans{C. Oestrogen}{Testosterone is the primary male hormone.}

\begin{qblock}
\textbf{77.} The highest concentration of cone cells in the human eye is found at the:\\
A. Blind spot \quad B. Cornea \quad C. Fovea centralis (Yellow spot) \quad D. Sclera
\end{qblock}
\ans{C. Fovea centralis}{It provides the sharpest vision and colour detection.}

\begin{qblock}
\textbf{79.} The hormone that regulates the amount of water reabsorbed by the kidneys is:\\
A. Adrenaline \quad B. Aldosterone \quad C. Antidiuretic hormone (ADH) \quad D. Thyroxine
\end{qblock}
\ans{C. Antidiuretic hormone (ADH)}{Also known as vasopressin; lack of it causes diabetes insipidus.}

\topicbanner{SECTION VI: REPRODUCTION \& GENETICS}

\begin{qblock}
\textbf{23.} The total number of chromosomes in a normal human gamete (sperm or egg) is:\\
A. 46 \quad B. 23 \quad C. 22 \quad D. 44
\end{qblock}
\ans{B. 23}{Gametes are haploid, meaning they carry half the normal number of chromosomes.}

\begin{qblock}
\textbf{32.} Continuous variation in human populations is best illustrated by:\\
A. Blood groups \quad B. Fingerprints \quad C. Height \quad D. Sex
\end{qblock}
\ans{C. Height}{Traits like height or skin colour have a range of intermediate values, unlike distinct traits like blood groups.}

\begin{qblock}
\textbf{52.} The basic unit of heredity is the:\\
A. Chromosome \quad B. Nucleus \quad C. Gene \quad D. Chromatid
\end{qblock}
\ans{C. Gene}{Genes are segments of DNA that determine traits.}

\begin{qblock}
\textbf{53.} An individual with the genotype AS for the sickle cell trait is considered:\\
A. A carrier \quad B. A sufferer \quad C. Immune to all diseases \quad D. Homozygous
\end{qblock}
\ans{A. A carrier}{They are heterozygous and have a survival advantage against malaria.}

\begin{qblock}
\textbf{64.} The nitrogenous base found in RNA but NOT in DNA is:\\
A. Adenine \quad B. Guanine \quad C. Thymine \quad D. Uracil
\end{qblock}
\ans{D. Uracil}{In RNA, Uracil replaces Thymine and pairs with Adenine.}

\begin{qblock}
\textbf{65.} Hemophilia and colour blindness are examples of:\\
A. Dominant traits \quad B. Sex-linked traits \quad C. Continuous variations \quad D. Co-dominant traits
\end{qblock}
\ans{B. Sex-linked traits}{The genes for these conditions are carried on the X chromosome.}

\begin{qblock}
\textbf{78.} The haploid number of chromosomes in humans is:\\
A. 46 \quad B. 23 \quad C. 22 \quad D. 44
\end{qblock}
\ans{B. 23}{This is the number found in sperm and egg cells.}

\begin{qblock}
\textbf{80.} In mammalian reproduction, fertilization typically occurs in the:\\
A. Uterus \quad B. Ovary \quad C. Fallopian tube (Oviduct) \quad D. Vagina
\end{qblock}
\ans{C. Fallopian tube}{The zygote then moves to the uterus to implant.}

\begin{qblock}
\textbf{81.} Identical twins are formed when:\\
A. Two eggs are fertilized by two different sperms \quad B. One egg is fertilized by two sperms \quad C. One egg is fertilized by one sperm and the zygote splits into two \quad D. The ovary releases two eggs simultaneously
\end{qblock}
\ans{C. One egg fertilized by one sperm splits}{Fraternal twins come from two separate eggs and sperms.}

\begin{qblock}
\textbf{82.} The specific type of cell division that results in the formation of gametes is:\\
A. Mitosis \quad B. Meiosis \quad C. Binary fission \quad D. Budding
\end{qblock}
\ans{B. Meiosis}{It halves the chromosome number to maintain the species number after fertilization.}

\begin{qblock}
\textbf{86.} A plant with a genotype TT is crossed with a plant of genotype tt. The genotype of the F1 generation is:\\
A. TT \quad B. tt \quad C. Tt \quad D. A mix of TT and tt
\end{qblock}
\ans{C. Tt}{All offspring will inherit `T' from one parent and `t' from the other.}

\begin{qblock}
\textbf{87.} The sequence of amino acids in a protein is determined by the sequence of bases in:\\
A. rRNA \quad B. tRNA \quad C. mRNA \quad D. DNA only
\end{qblock}
\ans{C. mRNA}{Messenger RNA carries the genetic code from DNA to the ribosomes for translation.}

\begin{qblock}
\textbf{92.} Incomplete dominance is a genetic scenario where:\\
A. One allele completely hides the other \quad B. The heterozygous phenotype is a blend of the two homozygous phenotypes \quad C. Both alleles are expressed equally and distinctly \quad D. The trait is carried on the X chromosome
\end{qblock}
\ans{B. Blend of two phenotypes}{e.g., Red flower x White flower = Pink flower. Distinct equal expression is Co-dominance.}

\begin{qblock}
\textbf{101.} Which of the following describes an organism that has two identical alleles for a particular trait?\\
A. Heterozygous \quad B. Homozygous \quad C. Phenotypic \quad D. Recessive
\end{qblock}
\ans{B. Homozygous}{e.g., TT or tt. Heterozygous means having different alleles, e.g., Tt.}

\topicbanner{SECTION VII: ECOLOGY \& EVOLUTION}

\begin{qblock}
\textbf{13.} A biological association where one organism attaches itself to another for transport without causing harm is:\\
A. Parasitism \quad B. Predation \quad C. Commensalism \quad D. Mutualism
\end{qblock}
\ans{C. Commensalism}{An example is the remora fish and the shark.}

\begin{qblock}
\textbf{25.} In the taxonomic classification of living organisms, which is the highest and most inclusive category?\\
A. Class \quad B. Order \quad C. Kingdom \quad D. Phylum
\end{qblock}
\ans{C. Kingdom}{The order is: Kingdom, Phylum, Class, Order, Family, Genus, Species.}

\begin{qblock}
\textbf{30.} An ecological niche is best defined as:\\
A. The habitat of an organism \quad B. The functional role of an organism in its environment \quad C. The feeding level of an organism \quad D. The physical space an organism occupies
\end{qblock}
\ans{B. The functional role of an organism}{Niche includes how it feeds, reproduces, and interacts with the ecosystem.}

\begin{qblock}
\textbf{49.} An instrument used in ecology to measure wind speed is the:\\
A. Hygrometer \quad B. Anemometer \quad C. Barometer \quad D. Wind vane
\end{qblock}
\ans{B. Anemometer}{A wind vane measures wind direction, not speed.}

\begin{qblock}
\textbf{50.} Edaphic factors in an ecosystem refer strictly to:\\
A. Water conditions \quad B. Light availability \quad C. Soil factors \quad D. Temperature
\end{qblock}
\ans{C. Soil factors}{This includes soil pH, texture, and mineral content.}

\begin{qblock}
\textbf{51.} In a food chain, organisms that feed directly on producers are called:\\
A. Secondary consumers \quad B. Carnivores \quad C. Decomposers \quad D. Primary consumers
\end{qblock}
\ans{D. Primary consumers}{Typically herbivores like grasshoppers or cows.}

\begin{qblock}
\textbf{66.} The concept of ``Survival of the Fittest'' is central to the evolutionary theory proposed by:\\
A. Jean-Baptiste Lamarck \quad B. Gregor Mendel \quad C. Charles Darwin \quad D. Louis Pasteur
\end{qblock}
\ans{C. Charles Darwin}{Through the mechanism of Natural Selection.}

\begin{qblock}
\textbf{67.} The primary pollutant responsible for the formation of acid rain is:\\
A. Carbon monoxide \quad B. Sulphur dioxide \quad C. Chlorofluorocarbons (CFCs) \quad D. Methane
\end{qblock}
\ans{B. Sulphur dioxide (SO2)}{It reacts with water vapour to form sulfuric acid.}

\begin{qblock}
\textbf{68.} In ecology, the maximum population size that an environment can sustain is called its:\\
A. Population density \quad B. Ecological niche \quad C. Carrying capacity \quad D. Trophic level
\end{qblock}
\ans{C. Carrying capacity}{Determined by available resources like food, water, and space.}

\begin{qblock}
\textbf{83.} The relationship between a tapeworm and a human is described as:\\
A. Mutualism \quad B. Ectoparasitism \quad C. Endoparasitism \quad D. Commensalism
\end{qblock}
\ans{C. Endoparasitism}{The tapeworm lives inside the host's body.}

\begin{qblock}
\textbf{84.} The primary source of energy in any terrestrial food chain is:\\
A. Water \quad B. Soil \quad C. The Sun \quad D. Green plants
\end{qblock}
\ans{C. The Sun}{Plants convert solar energy into chemical energy.}

\begin{qblock}
\textbf{85.} The process by which an organism maintains a constant internal environment is:\\
A. Homeostasis \quad B. Haemostasis \quad C. Plasmolysis \quad D. Osmoregulation
\end{qblock}
\ans{A. Homeostasis}{Examples include temperature control and blood sugar regulation.}

\begin{qblock}
\textbf{88.} Which of the following is an abiotic factor in an ecosystem?\\
A. Predators \quad B. Pathogens \quad C. Temperature \quad D. Competitors
\end{qblock}
\ans{C. Temperature}{Abiotic means non-living physical or chemical factors.}

\begin{qblock}
\textbf{93.} The theory of ``Use and Disuse'' of organs was postulated by:\\
A. Charles Darwin \quad B. Gregor Mendel \quad C. Jean-Baptiste Lamarck \quad D. Thomas Morgan
\end{qblock}
\ans{C. Jean-Baptiste Lamarck}{He incorrectly believed that traits acquired during a lifetime could be inherited.}

\begin{qblock}
\textbf{96.} A community of interacting organisms and their physical environment is a(n):\\
A. Population \quad B. Biosphere \quad C. Ecosystem \quad D. Habitat
\end{qblock}
\ans{C. Ecosystem}{It combines the biotic community and abiotic surroundings.}

\topicbanner{SECTION VIII: DISEASE, NUTRITION \& DIVERSITY}

\begin{qblock}
\textbf{6.} Which of the following is a fat-soluble vitamin?\\
A. Vitamin B1 \quad B. Vitamin C \quad C. Vitamin B12 \quad D. Vitamin K
\end{qblock}
\ans{D. Vitamin K}{Vitamins A, D, E, and K are fat-soluble, while B and C are water-soluble.}

\begin{qblock}
\textbf{14.} The vector for the parasite that causes sleeping sickness is the:\\
A. Anopheles mosquito \quad B. Housefly \quad C. Tsetse fly \quad D. Sandfly
\end{qblock}
\ans{C. Tsetse fly}{It transmits the Trypanosoma parasite.}

\begin{qblock}
\textbf{15.} Which of the following organisms exhibits both plant and animal characteristics?\\
A. Amoeba \quad B. Paramecium \quad C. Euglena \quad D. Spirogyra
\end{qblock}
\ans{C. Euglena}{It has chloroplasts for photosynthesis like a plant, but lacks a cell wall and moves using a flagellum like an animal.}

\begin{qblock}
\textbf{19.} Which structure connects a bone to another bone at a joint?\\
A. Tendon \quad B. Cartilage \quad C. Ligament \quad D. Muscle
\end{qblock}
\ans{C. Ligament}{Tendons connect muscle to bone.}

\begin{qblock}
\textbf{20.} The causative agent of malaria is:\\
A. Female Anopheles mosquito \quad B. Plasmodium \quad C. Vibrio cholerae \quad D. Trypanosoma
\end{qblock}
\ans{B. Plasmodium}{The mosquito is just the vector/carrier; the actual disease-causing agent is the Plasmodium protozoan.}

\begin{qblock}
\textbf{27.} The structure used for osmoregulation in \textit{Amoeba} is the:\\
A. Food vacuole \quad B. Nucleus \quad C. Pseudopodium \quad D. Contractile vacuole
\end{qblock}
\ans{D. Contractile vacuole}{It actively expels excess water from the cell to prevent bursting.}

\begin{qblock}
\textbf{99.} Which of the following is a symptom of scurvy?\\
A. Bowed legs \quad B. Bleeding gums \quad C. Night blindness \quad D. Goitre
\end{qblock}
\ans{B. Bleeding gums}{Scurvy is caused by a deficiency of Vitamin C.}

\end{multicols}

\vspace{10pt}
\begin{tcolorbox}[enhanced, colback=hackbg, colframe=hackborder,
  boxrule=1.5pt, arc=6pt, left=14pt, right=14pt, top=10pt, bottom=10pt]
{\color{hackborder}\large\bfseries EXAM STRATEGY REMINDERS}
\vspace{6pt}
\begin{enumerate}[leftmargin=20pt, itemsep=6pt, topsep=2pt]
  \item \textbf{Read every option:} Never stop at the first correct-seeming answer; the best answer may come later.
  \item \textbf{Vector vs. causative agent:} The mosquito carries malaria, but \textit{Plasmodium} causes it. Always distinguish vector from pathogen.
  \item \textbf{Left vs. right heart:} Bicuspid valve = left side; Tricuspid valve = right side.
  \item \textbf{Haploid vs. diploid:} Gametes have 23 chromosomes (haploid); somatic cells have 46 (diploid).
  \item \textbf{Epigeal vs. Hypogeal:} Beans emerge above ground (Epigeal); Maize stays below (Hypogeal).
\end{enumerate}
\vspace{4pt}
\hfill{\normalsize\color{accentgreen}\textbf{You are prepared. Trust the process. Aim for UNIPORT!}}
\end{tcolorbox}

\end{document}
