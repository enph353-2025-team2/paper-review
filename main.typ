#import "@preview/typslides:1.3.0": *

#let bra(content) = $lr(chevron.l #content|)$
/// Dirac ket: ket(v)
#let ket(content) = $lr(|#content chevron.r)$

/// Dirac braket. Examples:
/// - braket(a)
/// - braket(u, v)
/// - braket(u, A, v)
#let braket(..args) = {
  let bra = args.pos().at(0, default: none)
  let ket = args.pos().at(-1, default: bra)

  if args.pos().len() <= 2 {
    $ lr(chevron.l bra#h(0pt)mid(|)#h(0pt)ket chevron.r) $
  } else {
    let middle = args.pos().at(1)
    $ lr(chevron.l bra#h(0pt)mid(|)#h(0pt)middle#h(0pt)mid(|)#h(0pt)ket chevron.r) $
  }
}

// #set framed(
//   size: 11pt
// )

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "bluey",
  font: "Fira Sans",
  font-size: 20pt,
  link-style: "color",
  show-progress: true,
)

// The front slide is the first slide of your presentation
#front-slide(
  title: "Quantum Embeddings for Machine Learning",
  subtitle: [Team 2, ENPH 353],
  authors: "Joshua Himmens and George Sleen",
  info: "S. Lloyd, M. Schuld, A. Ijaz, J. Izaac, and N. Killoran, “Quantum embeddings for machine learning,” arXiv preprint arXiv:2001.03622, 2020.",
)


#focus-slide(text-size: 25pt)[
  - Quantum computers have extremely limited circuit depths
  - Variational quantum classifiers struggle to train embeddings
  - Embeddings can be trained to naturally distinguish classes
  - There are competing metrics to semantic embeddings
]

// Title slides create new sections
#title-slide[
  Background
]

#slide(title: "Qubits", outlined: true)[
  #framed[Quantum computers operate on qubits, the fundamental unit of quantum information]
  
  #cols(columns: (2fr, 1fr), gutter: 2em)[
  - A qubit is a unit of quantum information similar to a classical bit
  
  - They exist as a superposition of the eigenvalues $ket(0)$ and $ket(1)$ on a 2D sphere
  
  - Qubits are operated on by performing rotations on the vector in the sphere
  ][
  #image("bloch-sphere.png")
  ]
]  

#slide(title: "Qubits and Quantum Computers")[
  #framed[Quantum computers operate on qubits, the fundamental unit of quantum information]
  
  #cols(columns: (2fr, 1fr), gutter: 2em)[
  - Qubits are difficult to work with, they decohere (lose their state) extremely quickly
  
  - Qubits can interfere with each other // I'm not totally sure why this is relevant at this point
  ][
  #image("bloch-sphere.png")
  ]
]

#slide(title: "Classification and Hyperplanes", outlined: true)[
  #framed[Classification of data is done by creating hyperplanes in a high dimensional Hilbert space]
  
  #cols(columns: (1fr, 1fr), gutter: 2em)[
    - Each piece of data is embedded as a _point_ in a Hilbert space
    
    - $n$ qubits form a $2^n$ dimensional Hilbert space
   
    - Hyperplanes are used to classify the embedded data
  ][
    #image("hyperplane-classification.png")
  ]
]

#title-slide[
  Implementations
]

#slide(title: "Approaches", outlined: true)[
  #framed[Two complementary approaches to quantum machine learning]
  #set align(top)
  
  #cols(colums: (1fr, 1fr), gutter: 2em)[
    *Quantum Metric Learning*
    - Training is done to optimize the embedding such 
    - The classifier is analytically chosen after training
    #image("metric-learning.png")
  ][
    *Variational Quantum Classifiers (VQCs)*
    - Classifier is a parametrized variational quantum circuit
    - Similar to traditional machine learning
    - The embedding is only weakly trainable
  ]
]

#slide(title: "NISQ Computing", outlined: true)[
  #framed[Neural embedding networks are too large for NISQ computers]
  #cols(columns: (3fr, 1fr), gutter: 2em)[
    - Noisy intermediate scale quantum (NISQ) computers only permit limited depth due to qubit decoherence
    - Network scales cannot get large enough to make VQCs alone effective
    - Qubit decoherence times are on the order of *1ms*
  ][
    #image("nisq.png")
  ]
]

#slide(title: "Loss Functions for Metric Learning", outlined: true)[
  #framed[Quantum metric's loss function is a distance metric]
  - Metric learning aims to:
    - Maximize distance between unrelated data (Maximize trace distance)
    - Minimize distance between related data (Maximize fidelity)
  #set align(center)
    #image("data-overlap.png", width: 65%)
]

#slide(title: "Distance Metric Implementations", outlined: true)[ 
  #framed[The Hilbert-Schmidt distance metric is easier to optimize than the trace distance and gives similar results]
  #v(1cm)
  #cols(columns: (1fr, 1fr), gutter: 2em)[
    - Trace distance $D_tr$ is essential to quantum information
    - Hilbert-Schmidt distance $D_(H S)$ is closely related and much easier to compute
    - Much easier to compute means it's optimized better
  ][
   $D_tr (rho, sigma) = 1/2 T r[rho - sigma]$
   
   $D_("HS") (rho, sigma) = T r[(rho - sigma)^2]$

   #line(length: 100%)

   $1/2 D_("HS") <= D^2_tr <= r D_("HS")$

   $r = frac("rank"(rho)"rank"(sigma), "rank"(rho) + "rank"(sigma))$
  ]
  #v(2cm)
]

#slide(title: "SWAP procedure", outlined: true)[
  #framed[The efficacy of a quantum embedding is measured by performing a SWAP operation to find the fidelity. Trace distance is measured directly]
  
  #cols(columns: (1fr, 1fr, 1fr), gutter: 2em)[
    *Fidelity*
    - How tightly data is clustered
    - $F = abs((braket(phi, psi))^2)$
  ][
    *Trace distance*
    - How far apart data clusters are
    - $D_tr (rho, sigma) = 1/2 T r[rho - sigma]$
  ][
    #image("fidelity-distance.png")
  ]

  The SWAP procedure is a simple quantum circuit that creates an interference pattern between the swapped and not swapped data. This is used to measure the fidelity of the data.
]


#focus-slide(text-size: 25pt)[
  #text(size: 60pt)[Questions!]
  
  - Quantum computers have extremely limited circuit depths
  - Variational quantum classifiers struggle to train embeddings
  - Embeddings can be trained to naturally distinguish classes
  - There are competing metrics to semantic embeddings
]