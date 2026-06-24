export type RelicImage = Resource | string;

export class Relic {
  id: string;
  name: string;
  dynasty: string;
  material: string;
  imageUrl: RelicImage;
  intro: string;
  museum: string;
  description: string;
  sourceImageUrl: string;

  constructor(
    id: string,
    name: string,
    dynasty: string,
    material: string,
    imageUrl: RelicImage,
    intro: string,
    museum: string,
    description: string,
    sourceImageUrl: string
  ) {
    this.id = id;
    this.name = name;
    this.dynasty = dynasty;
    this.material = material;
    this.imageUrl = imageUrl;
    this.intro = intro;
    this.museum = museum;
    this.description = description;
    this.sourceImageUrl = sourceImageUrl;
  }
}

const placeholderRelicImage: Resource = $r('app.media.placeholder_relic');

// Migrated from Relic-system/database/graph/sample_relics.json.
export const relics: Relic[] = [
  new Relic(
    'r001',
    'Ritual Bronze Ding',
    'Western Zhou',
    'Bronze',
    placeholderRelicImage,
    'Ceremonial tripod vessel with taotie mask motif; used for meat offerings at ancestral rites.',
    'British Museum, London',
    'Ceremonial tripod vessel with taotie mask motif; used for meat offerings at ancestral rites.',
    'https://placehold.co/960x720/3d3630/c9b896?text=Bronze+Ding'
  ),
  new Relic(
    'r002',
    'Celadon Longquan Vase',
    'Southern Song',
    'Stoneware with celadon glaze',
    placeholderRelicImage,
    'Longquan kiln vase with pooled jade-green glaze and subtle carved lotus scrolling.',
    'Musee Guimet, Paris',
    'Longquan kiln vase with pooled jade-green glaze and subtle carved lotus scrolling.',
    'https://placehold.co/960x720/2a3d35/a8c9b0?text=Celadon+Vase'
  ),
  new Relic(
    'r003',
    'Gilt-Bronze Buddha',
    'Northern Wei',
    'Gilt bronze',
    placeholderRelicImage,
    'Small votive figure with flame-shaped aureole and traces of mercury gilding on the robes.',
    'Metropolitan Museum of Art, New York',
    'Small votive figure with flame-shaped aureole and traces of mercury gilding on the robes.',
    '/placeholder-relic.svg'
  ),
  new Relic(
    'r004',
    'Famille Rose Plate',
    'Qing (Qianlong)',
    'Porcelain with overglaze enamels',
    placeholderRelicImage,
    'Export-style plate with famille rose enamels depicting peony sprays and gilt rim.',
    'Victoria and Albert Museum, London',
    'Export-style plate with famille rose enamels depicting peony sprays and gilt rim.',
    '/placeholder-relic.svg'
  ),
  new Relic(
    'r005',
    'Oracle Bone Fragment',
    'Shang',
    'Tortoise plastron',
    placeholderRelicImage,
    'Inscribed oracle bone registering a divination on rainfall and barley harvest.',
    'Royal Ontario Museum, Toronto',
    'Inscribed oracle bone registering a divination on rainfall and barley harvest.',
    '/placeholder-relic.svg'
  ),
  new Relic(
    'r006',
    'Landscape Handscroll',
    'Yuan',
    'Ink and color on silk',
    placeholderRelicImage,
    'Mountain-and-water motif with dispersed temples; album leaves originally from a court set.',
    'Cleveland Museum of Art, Ohio',
    'Mountain-and-water motif with dispersed temples; album leaves originally from a court set.',
    '/placeholder-relic.svg'
  ),
  new Relic(
    'r007',
    'White Jade Bi Disc',
    'Han',
    'Nephrite jade',
    placeholderRelicImage,
    'Perforated ritual disc carved with swirling grain-pattern relief on both faces.',
    'Freer Gallery of Art, Washington D.C.',
    'Perforated ritual disc carved with swirling grain-pattern relief on both faces.',
    '/placeholder-relic.svg'
  ),
  new Relic(
    'r008',
    'Dragon Robe Panel',
    'Ming',
    'Silk embroidered with gold couching',
    placeholderRelicImage,
    'Robe fragment with five-clawed dragon chasing a flaming pearl among clouds.',
    'Asian Art Museum, San Francisco',
    'Robe fragment with five-clawed dragon chasing a flaming pearl among clouds.',
    '/placeholder-relic.svg'
  ),
  new Relic(
    'r009',
    'Zhou Ritual Gui Vessel',
    'Western Zhou',
    'Bronze',
    placeholderRelicImage,
    'Late Western Zhou inscribed gui paired typologically with tripod ding forms.',
    'Freer Gallery of Art, Washington D.C.',
    'Late Western Zhou inscribed gui paired typologically with tripod ding forms.',
    '/placeholder-relic.svg'
  )
];

export function findRelicById(id: string): Relic | undefined {
  return relics.find((relic: Relic) => relic.id === id);
}
