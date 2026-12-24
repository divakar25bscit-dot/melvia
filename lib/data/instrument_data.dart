import '../models/instrument.dart';

/// Curated traditional instrument collection.
/// Historical/cultural notes are written to be broadly accurate and respectful.
/// Where origins or practices vary by community, the text reflects that.
class InstrumentData {
  InstrumentData._();

  static const List<Instrument> instruments = [
    Instrument(
      id: 'veena',
      name: 'Veena',
      description:
          'A revered plucked string instrument of the Indian subcontinent, known for its deep, resonant voice and close association with classical learning.',
      imageUrl:
          'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'String Instruments',
      tags: ['Classical'],
      history:
          'The name "veena" has been used in Indian texts for different string instruments over a long period. The form most widely seen today in Carnatic music, the Saraswati veena, developed in South India and is commonly described as taking its familiar shape in the Thanjavur region during the early modern period. Its history reflects continuity as well as change across regions and eras.',
      culturalSignificance:
          'In South Indian Carnatic music, the veena holds a place of high esteem and is associated with learning, devotion, and refined musical expression. The instrument is also symbolically linked to Saraswati, the Hindu goddess of knowledge and arts. Its role and meaning can vary by tradition and community.',
      materials:
          'Traditionally crafted from seasoned jackwood, with a large resonating gourd (tumba), a smaller gourd for support, metal frets set in wax, and metal strings (typically four melody and three drone/rhythm strings).',
      playingMethod:
          'The musician sits cross-legged and rests the veena\'s gourd on the lap. The left hand presses and glides along the frets to shape melody, while the right hand plucks the strings with finger plectra, producing the characteristic gamaka (ornamentation) of Carnatic music.',
      traditionalUses:
          'Carnatic classical concerts, solo recitals, accompaniment for vocal music, temple and devotional settings, and music education.',
      classification: 'Plucked string chordophone (lute / long-necked zither-lute family)',
      isFeatured: true,
      isPopular: true,
    ),
    Instrument(
      id: 'sitar',
      name: 'Sitar',
      description:
          'The shimmering voice of Hindustani classical music, known for its lyrical melody and sympathetic resonance.',
      imageUrl:
          'https://images.unsplash.com/photo-1510915361894-db8b60106cb1?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'String Instruments',
      tags: ['Classical'],
      history:
          'The sitar is commonly described as developing over centuries in the Indian subcontinent, with influences from earlier long-necked lutes of the region. By the 18th century it had become a prominent concert instrument in Hindustani music, and it gained wide international recognition in the 20th century.',
      culturalSignificance:
          'The sitar holds an important place in Hindustani classical performance and is also heard in devotional, film, and fusion contexts. It is often recognized globally as one of the emblematic instruments of Indian music.',
      materials:
          'A seasoned gourd resonator (tumba), a wooden neck (often teak or tun), metal strings, movable arched frets, and sympathetic strings running beneath the frets.',
      playingMethod:
          'Played seated, the musician plucks the main strings with a wire plectrum (mizrab) worn on the index finger. The left hand presses and pulls strings along curved frets to create melody, bends, and ornamentation.',
      traditionalUses:
          'Hindustani classical concerts, solo recitals, accompaniment, cultural festivals, and educational performances.',
      classification: 'Plucked string chordophone (lute family)',
      isFeatured: true,
      isPopular: true,
    ),
    Instrument(
      id: 'tabla',
      name: 'Tabla',
      description:
          'A pair of hand drums with a vast rhythmic vocabulary, central to North Indian music.',
      imageUrl:
          'https://images.unsplash.com/photo-1519892300165-cb5542fb47c7?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Percussion Instruments',
      tags: ['Classical'],
      history:
          'The tabla is widely associated with North Indian music. Its historical development is discussed by scholars with some differing views, but it has been prominent in Hindustani classical performance for several centuries and continues to evolve through living traditions.',
      culturalSignificance:
          'Tabla accompanies vocal and instrumental music and is also performed as a solo instrument. Its rich rhythmic language (tala) and expressive strokes make it a foundation of many North Indian musical forms, from classical to devotional and popular music.',
      materials:
          'Two drums: a smaller wooden dayan and a larger metal or clay bayan. Both have layered skin heads with a black tuning paste (syahi) that helps produce distinct pitch and tone.',
      playingMethod:
          'Played with the fingers and palms, producing a wide range of named strokes. The bayan\'s pitch can be modulated by palm pressure, giving the tabla its characteristic singing quality.',
      traditionalUses:
          'Classical concerts, accompaniment for vocal and instrumental music, devotional music, fusion, and cultural events.',
      classification: 'Membranophone (pair of hand drums)',
      isFeatured: true,
      isPopular: true,
    ),
    Instrument(
      id: 'mridangam',
      name: 'Mridangam',
      description:
          'The principal rhythmic companion of Carnatic music, valued for clarity and depth.',
      imageUrl:
          'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Percussion Instruments',
      tags: ['Classical'],
      history:
          'The mridangam has a long association with South Indian music and temple traditions. It is mentioned in relation to older Indian percussion forms, and over time it became established as the leading rhythmic instrument of the Carnatic concert tradition.',
      culturalSignificance:
          'In Carnatic music, the mridangam provides the rhythmic framework (tala) and engages in lively dialogue with the main performer. It is also used in devotional music and dance accompaniment, and is respected as an instrument requiring years of disciplined training.',
      materials:
          'A hollowed jackwood body with two heads made of layered leather. The right head is tuned to the tonic pitch, while the left head is treated with a paste (often of semolina and water) before performance to achieve a deep bass tone.',
      playingMethod:
          'Placed horizontally across the lap, the drummer strikes the two heads with fingers and palms to produce a wide variety of crisp and resonant strokes.',
      traditionalUses:
          'Carnatic concerts, dance accompaniment (such as Bharatanatyam), devotional music, and rhythmic solos (tani avartanam).',
      classification: 'Membranophone (double-headed barrel drum)',
      isPopular: true,
    ),
    Instrument(
      id: 'flute',
      name: 'Flute (Bansuri)',
      description:
          'A bamboo side-blown flute whose gentle tone is deeply woven into Indian music and folklore.',
      imageUrl:
          'https://images.unsplash.com/photo-1621368286550-f54551f39b91?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Wind Instruments',
      tags: ['Folk', 'Classical'],
      history:
          'Bamboo flutes have a long history in the Indian subcontinent, appearing in ancient art and literature. The concert bansuri used in Hindustani classical music today was developed and popularized in the 20th century, notably through the work of musicians such as Pannalal Ghosh.',
      culturalSignificance:
          'The flute holds a special place in Indian culture and is often associated with Lord Krishna in Hindu tradition. Beyond classical concerts, bamboo flutes are played in folk music across many regions of India, with styles and forms that vary locally.',
      materials:
          'Typically made from a single length of bamboo, with six or seven finger holes. The simple construction requires careful selection and tuning by the maker.',
      playingMethod:
          'Held horizontally and blown across the embouchure hole. The player covers finger holes to produce notes and uses breath control and finger techniques to create ornamentation and subtle pitch bends.',
      traditionalUses:
          'Hindustani classical music, folk music, devotional music, film music, and personal enjoyment.',
      classification: 'Aerophone (side-blown bamboo flute)',
      isPopular: true,
    ),
    Instrument(
      id: 'shehnai',
      name: 'Shehnai',
      description:
          'A celebratory double-reed instrument whose sound is synonymous with auspicious occasions in North India.',
      imageUrl:
          'https://images.unsplash.com/photo-1511192336575-5a79af67a629?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Wind Instruments',
      tags: ['Folk', 'Classical'],
      history:
          'The shehnai is believed to have developed from earlier folk oboes of the Indian subcontinent. It became widely known as a ceremonial instrument and later entered the Hindustani classical concert stage, notably through the artistry of Ustad Bismillah Khan in the 20th century.',
      culturalSignificance:
          'In many parts of North India, the sound of the shehnai is considered auspicious and is closely associated with weddings, temple rituals, and festive processions. Its presence often signals celebration and blessing.',
      materials:
          'Made of wood with a flared metal bell at the end. It uses a double reed (usually made from reed or cane) that produces its distinctive buzzing, reedy timbre.',
      playingMethod:
          'The player blows into the double reed and uses finger holes to control pitch. Continuous breath control and ornamentation give the shehnai its lively, singing character.',
      traditionalUses:
          'Weddings, temple ceremonies, festivals, processions, and Hindustani classical performances.',
      classification: 'Aerophone (double-reed oboe)',
    ),
    Instrument(
      id: 'sarangi',
      name: 'Sarangi',
      description:
          'A bowed instrument famed for its ability to echo the nuances of the human voice.',
      imageUrl:
          'https://images.unsplash.com/photo-1520523839897-bd0b52f945a0?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'String Instruments',
      tags: ['Folk', 'Classical'],
      history:
          'The sarangi\'s roots are linked to folk bowed instruments of South Asia. Over time it became an important accompaniment instrument in Hindustani classical music, especially for vocal genres, and is also performed as a solo instrument.',
      culturalSignificance:
          'The sarangi is valued for its ability to imitate the subtle slides, ornaments, and emotional shades of the human voice. It has a strong presence in Hindustani classical, semi-classical, and regional folk traditions, though its practice and recognition have varied over time.',
      materials:
          'Carved from a single block of wood (often toon or teak), with a skin soundboard, three main gut strings, and a set of sympathetic metal strings. It is played with a heavy horsehair bow.',
      playingMethod:
          'The musician holds the sarangi vertically and stops the strings with the cuticles or sides of the fingertips of the left hand, allowing for smooth glides. The right hand bows the strings.',
      traditionalUses:
          'Hindustani classical accompaniment, solo performance, folk music, and semi-classical forms such as thumri.',
      classification: 'Bowed string chordophone (fiddle)',
    ),
    Instrument(
      id: 'dhol',
      name: 'Dhol',
      description:
          'A powerful double-sided drum that drives celebration, dance, and folk music across South Asia.',
      imageUrl:
          'https://images.unsplash.com/photo-1533174072545-7a4b6ad7a6c3?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Percussion Instruments',
      tags: ['Folk'],
      history:
          'Double-headed drums of this kind have long been part of South Asian folk traditions. The dhol appears in many regional forms and names, with histories that vary by place. It has remained a living, community-centered instrument rather than a single standardized classical form.',
      culturalSignificance:
          'The dhol is strongly associated with celebration, harvest festivals, weddings, and dance traditions such as bhangra in Punjab. Its energetic sound brings people together and often marks moments of public joy.',
      materials:
          'A wooden barrel-shaped shell with two drumheads (often goat skin), stretched and tensioned with rope or modern mechanical fittings. A bass side and a higher-pitched treble side create its characteristic contrast.',
      playingMethod:
          'Usually slung over the shoulder or around the neck, the dhol is struck with two sticks: a heavier stick for the bass side and a thinner, flexible stick for the treble side.',
      traditionalUses:
          'Folk dances, weddings, festivals, processions, and popular music.',
      classification: 'Membranophone (double-headed barrel drum)',
      isPopular: true,
    ),
    Instrument(
      id: 'nadaswaram',
      name: 'Nadaswaram',
      description:
          'A majestic South Indian double-reed instrument, revered in temples and classical concerts.',
      imageUrl:
          'https://images.unsplash.com/photo-1465821185615-20b3c2fbf41b?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Wind Instruments',
      tags: ['Classical', 'Folk'],
      history:
          'The nadaswaram is part of a family of South Indian wind instruments with deep roots in temple and folk practice. Over centuries it became one of the most prominent melodic instruments in Tamil musical culture and an important part of Carnatic music.',
      culturalSignificance:
          'The nadaswaram is considered highly auspicious in many South Indian traditions and is commonly played at temple festivals, weddings, and religious ceremonies. It is also performed in classical concert settings, often accompanied by the thavil.',
      materials:
          'Traditionally made from a hardwood body with a flared wooden bell. It uses a double reed made from a type of cane, and several small holes for tuning and finger control.',
      playingMethod:
          'The player blows through the double reed, using circular breathing to sustain long phrases. Finger holes are used to produce melody, with rich ornamentation characteristic of Carnatic music.',
      traditionalUses:
          'Temple festivals, weddings, religious processions, and Carnatic classical concerts.',
      classification: 'Aerophone (double-reed oboe)',
    ),
    Instrument(
      id: 'thavil',
      name: 'Thavil',
      description:
          'A robust South Indian barrel drum, the traditional rhythmic partner of the nadaswaram.',
      imageUrl:
          'https://images.unsplash.com/photo-1471478331149-c72f17e33c73?auto=format&fit=crop&w=1200&q=80',
      country: 'India',
      region: 'South Asia',
      category: 'Percussion Instruments',
      tags: ['Folk', 'Classical'],
      history:
          'The thavil has a long-standing role in South Indian temple and folk music. It developed as a powerful outdoor percussion instrument capable of projecting rhythm in large gatherings and is closely associated with the nadaswaram ensemble tradition.',
      culturalSignificance:
          'The thavil is an essential part of auspicious ceremonies, temple festivals, and weddings in many Tamil communities. Its energetic rhythms are closely linked with celebration and public ritual.',
      materials:
          'A hollow wooden shell with two drumheads. The right side is played with a thimble-like cap on the fingers, and the left side is struck with a short stick. The skins are stretched and fastened with hoops.',
      playingMethod:
          'Worn on the shoulder with a strap, the thavil is played on both sides simultaneously: the right hand produces sharp, articulated strokes while the left hand provides bass patterns with a stick.',
      traditionalUses:
          'Temple music, weddings, festivals, folk performances, and accompaniment for nadaswaram.',
      classification: 'Membranophone (double-headed barrel drum)',
    ),
    Instrument(
      id: 'didgeridoo',
      name: 'Didgeridoo',
      description:
          'An ancient wind instrument of Aboriginal Australia, known for its deep drone and living cultural meaning.',
      imageUrl:
          'https://images.unsplash.com/photo-1507838153414-b4b713384a76?auto=format&fit=crop&w=1200&q=80',
      country: 'Australia',
      region: 'Oceania',
      category: 'Wind Instruments',
      tags: ['Folk'],
      history:
          'The didgeridoo is associated with Aboriginal peoples of northern Australia and is widely regarded as having a very long history. Names, styles, and playing traditions vary by community; in some Yolngu contexts it is known as yidaki. Its use and meaning are not uniform across all Aboriginal cultures.',
      culturalSignificance:
          'For some Aboriginal communities, the instrument has cultural and ceremonial significance connected to place, story, and kinship. Practices and permissions around making and playing can be community-specific, so respectful representation is important.',
      materials:
          'Traditionally made from eucalyptus trunks naturally hollowed by termites, then cleaned and finished. A beeswax mouthpiece may be added for comfort and seal.',
      playingMethod:
          'The player vibrates the lips to create a drone and often uses circular breathing to sustain continuous sound. Rhythmic patterns are shaped with breath, tongue, and voice.',
      traditionalUses:
          'Ceremonial and cultural contexts (which vary by community), storytelling, and contemporary performance.',
      classification: 'Aerophone (natural trumpet / drone pipe)',
      isFeatured: true,
    ),
    Instrument(
      id: 'bagpipes',
      name: 'Bagpipes',
      description:
          "Scotland's iconic Great Highland bagpipes, known for their stirring sound and powerful presence.",
      imageUrl:
          'https://images.unsplash.com/photo-1470019693664-1d202d2c0907?auto=format&fit=crop&w=1200&q=80',
      country: 'Scotland',
      region: 'Europe',
      category: 'Wind Instruments',
      tags: ['Folk'],
      history:
          'Bagpipes exist in many parts of the world, but the Great Highland bagpipes became especially associated with Scotland. Their modern form developed over centuries, and they have been used in both folk and military contexts, including in pipe bands that became prominent from the 19th century onward.',
      culturalSignificance:
          'In Scotland, the Great Highland bagpipes are closely linked with ceremonies, remembrance, parades, and celebrations. They are also played in competitive piping and traditional music, carrying strong cultural identity and community meaning.',
      materials:
          'A bag (traditionally leather or synthetic), a chanter for melody, and drones that provide a continuous harmonic base. Reeds inside the chanter and drones produce the sound, commonly housed in wooden pipes.',
      playingMethod:
          'The player fills the bag with air and squeezes it with the arm to maintain a steady flow to the reeds, while fingering the chanter to play melody over the constant drone.',
      traditionalUses:
          'Ceremonies, parades, commemorations, folk music, pipe bands, and cultural celebrations.',
      classification: 'Aerophone (reed aerophone with air reservoir / bagpipe)',
    ),
    Instrument(
      id: 'shamisen',
      name: 'Shamisen',
      description:
          'A three-stringed Japanese lute at the heart of theatre, song, and storytelling.',
      imageUrl:
          'https://images.unsplash.com/photo-1528164344705-47542687000d?auto=format&fit=crop&w=1200&q=80',
      country: 'Japan',
      region: 'East Asia',
      category: 'String Instruments',
      tags: ['Folk', 'Classical'],
      history:
          'The shamisen is widely understood to have developed in Japan after related instruments arrived through the Ryukyu Kingdom, with roots tracing to the Chinese sanxian. It became established in Japanese music from the 16th century onward and grew into several distinct styles.',
      culturalSignificance:
          "The shamisen is heard in genres such as nagauta and jiuta, and in accompaniment for bunraku puppet theatre and kabuki. It is an important part of Japan's performing arts heritage and continues to be used in both traditional and contemporary music.",
      materials:
          'A wooden neck and a square body with a skin-covered resonator (traditionally animal skin; synthetic skins are also used today), fitted with three strings and played with a plectrum.',
      playingMethod:
          'The strings are plucked or struck with a large plectrum called a bachi. The player also uses left-hand techniques such as slides and subtle pitch shaping on the fretless neck.',
      traditionalUses:
          'Kabuki and bunraku theatre, folk songs, classical ensembles, and modern collaborations.',
      classification: 'Plucked string chordophone (lute)',
    ),
    Instrument(
      id: 'erhu',
      name: 'Erhu',
      description:
          'A two-stringed Chinese fiddle known for its haunting, voice-like expressiveness.',
      imageUrl:
          'https://images.unsplash.com/photo-1514119412350-e174d90d280e?auto=format&fit=crop&w=1200&q=80',
      country: 'China',
      region: 'East Asia',
      category: 'String Instruments',
      tags: ['Folk', 'Classical'],
      history:
          'The erhu belongs to the huqin family of bowed instruments. Instruments in this family have been documented in China over many centuries, and the modern erhu became especially prominent in the 20th century in solo, ensemble, and orchestral settings.',
      culturalSignificance:
          'The erhu is heard in Chinese opera, folk traditions, contemporary compositions, and Chinese orchestras. Its emotive sound has made it a familiar symbol of Chinese musical expression both within China and internationally.',
      materials:
          'A small wooden sound box (often hexagonal or round) traditionally covered with python skin, a long neck, two strings, and a bow with horsehair passed between the strings.',
      playingMethod:
          'The erhu is played seated with the sound box resting on the lap. The bow moves between the two strings, and pitch is shaped by pressing the strings without a fingerboard.',
      traditionalUses:
          'Chinese orchestras, solo performance, opera, folk music, film music, and contemporary works.',
      classification: 'Bowed string chordophone (fiddle)',
    ),
    Instrument(
      id: 'kora',
      name: 'Kora',
      description:
          'A 21-string West African bridge-harp whose cascading notes carry history and song.',
      imageUrl:
          'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1200&q=80',
      country: 'West Africa (Mandé tradition)',
      region: 'West Africa',
      category: 'String Instruments',
      tags: ['Folk'],
      history:
          "The kora is commonly associated with Mandé griot (jali) traditions in parts of West Africa, including present-day Mali, Guinea, Senegal, and The Gambia. Its exact origins are not definitively dated, but it is widely documented as a long-established instrument in the region's musical heritage.",
      culturalSignificance:
          'Traditionally linked to griot families who preserve and perform oral history, genealogy, and praise songs, the kora holds deep cultural importance. It is also performed today on concert stages around the world while remaining rooted in its community traditions.',
      materials:
          'A large calabash gourd resonator covered with cowhide, a long hardwood neck, and strings traditionally made of hide (now often nylon or fishing line).',
      playingMethod:
          'The player holds the kora upright and plucks the strings with the thumbs and index fingers of both hands, weaving interlocking melodic patterns.',
      traditionalUses:
          'Ceremonies, storytelling, praise singing, social gatherings, and concerts.',
      classification: 'Bridge-harp / harp-lute (string chordophone)',
      isFeatured: true,
      isPopular: true,
    ),
  ];

  static Instrument? getById(String id) {
    for (final i in instruments) {
      if (i.id == id) return i;
    }
    return null;
  }

  static List<String> get countries {
    final set = instruments.map((i) => i.country).toSet().toList();
    set.sort();
    return set;
  }

  static List<String> get regions {
    final set = instruments.map((i) => i.region).toSet().toList();
    set.sort();
    return set;
  }

  static List<Instrument> get featured =>
      instruments.where((i) => i.isFeatured).toList();

  static List<Instrument> get popular =>
      instruments.where((i) => i.isPopular).toList();

  static List<Instrument> byCategory(String category) {
    if (category == 'Folk Instruments') {
      return instruments.where((i) => i.tags.contains('Folk')).toList();
    }
    if (category == 'Classical Instruments') {
      return instruments.where((i) => i.tags.contains('Classical')).toList();
    }
    return instruments.where((i) => i.category == category).toList();
  }

  static List<Instrument> relatedTo(Instrument instrument, {int limit = 4}) {
    return instruments
        .where((i) =>
            i.id != instrument.id &&
            (i.category == instrument.category ||
                i.region == instrument.region ||
                i.tags.any((t) => instrument.tags.contains(t))))
        .take(limit)
        .toList();
  }
}
