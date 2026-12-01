# MediaTracker

Aplicació Flutter de gestió de pel·lícules i sèries.

**DAM 2 · Desenvolupament d'Interfícies · Activitat 2 – Generació d'interfícies bàsiques**

---

## A2 - T2 Model de dades, DTO i validacions

### Objectiu

En aquesta tasca desenvoluparem el **model de dades de MediaTracker**, l'aplicació Flutter de gestió de pel·lícules i sèries.

Haureu de definir l'entitat del domini, implementar el DTO que permetrà transformar les dades externes i incorporar les validacions necessàries.

L'objectiu és comprendre la diferència entre **les entitats del domini i els objectes de transferència de dades (DTO)**, així com la responsabilitat de cadascun dins de l'arquitectura de l'aplicació.

### 1. Entitat MediaContent

Creeu la classe `MediaContent` al fitxer:

```
lib/domain/entities/media_content.dart
```

Aquesta classe representarà tant pel·lícules com sèries, sense necessitat de crear subclasses.

Ha de contenir els atributs següents:

| Atribut | Tipus Dart | Descripció |
|---|---|---|
| `code` | `int` | Identificador únic del contingut |
| `title` | `String` | Títol |
| `director` | `String` | Director |
| `genre` | `String` | Gènere |
| `releaseDate` | `DateTime` | Data d'estrena |
| `platform` | `String` | Plataforma |
| `type` | `MediaType` | Tipus de contingut |
| `durationMinutes` | `int?` | Durada de la pel·lícula, en minuts |
| `seasons` | `int?` | Nombre de temporades de la sèrie |
| `episodes` | `int?` | Nombre total d'episodis de la sèrie |

Definiu també l'enumeració `MediaType`, amb els valors `movie` i `series`.

**Requisits d'implementació:**

- Tots els atributs han de ser `final`.
- El constructor ha d'utilitzar paràmetres amb nom.
- Els camps comuns han de ser obligatoris.
- Els camps específics de pel·lícules i sèries han de ser opcionals (`int?`).
- No s'ha d'utilitzar herència.

### 2. Validacions del model

Incorporeu al constructor les validacions necessàries per garantir que els objectes `MediaContent` siguin vàlids.

**Validacions comunes:**

- `code` ha de ser un enter positiu.
- `title`, `director`, `genre` i `platform` no poden ser cadenes buides ni contenir únicament espais.
- La data d'estrena ha de ser vàlida. Es permeten dates futures.

**Validacions específiques:**

| Tipus | Condicions |
|---|---|
| Pel·lícula (`movie`) | `durationMinutes` ha de ser positiu; `seasons` i `episodes` han de ser `null`. |
| Sèrie (`series`) | `seasons` i `episodes` han de ser positius; `durationMinutes` ha de ser `null`. |

Quan alguna condició no es compleixi, el constructor haurà de llançar una excepció `ArgumentError`.

**Important:** les validacions han de funcionar també en producció. Per tant, no s'han d'implementar exclusivament mitjançant `assert`.

### 3. Fitxer de dades JSON

Utilitzeu el fitxer `media_contents.json` proporcionat amb la tasca, que conté una col·lecció de pel·lícules i sèries.

Incorporeu-lo al vostre projecte a la ubicació:

```
assets/data/media_contents.json
```

Analitzeu-ne l'estructura, els atributs i els tipus de dades, especialment les diferències respecte de l'entitat `MediaContent`.

Declareu el fitxer a `pubspec.yaml` perquè Flutter el reconegui com un *asset*.

**Important:** No heu de modificar ni generar les dades del fitxer JSON. En aquesta fase l'utilitzareu per implementar i provar el DTO. La lectura del fitxer s'implementarà en una tasca posterior.

### 4. Classe MediaContentDto

Creeu la classe `MediaContentDto` al fitxer:

```
lib/data/dtos/media_content_dto.dart
```

Aquest DTO representarà les dades tal com es reben del JSON.

Ha d'incloure:

- Els atributs corresponents als camps del JSON, amb els tipus adequats.
- Un constructor amb paràmetres amb nom.
- Un constructor de fàbrica `MediaContentDto.fromJson(Map<String, dynamic> json)`.
- Un mètode `MediaContent toEntity()`.

El mètode `toEntity()` haurà de realitzar les transformacions següents:

| Dada del DTO | Dada del domini |
|---|---|
| `releaseDate` (String) | `releaseDate` (DateTime) |
| `type` ("P") | `MediaType.movie` |
| `type` ("S") | `MediaType.series` |

Els codis de tipus desconeguts han de provocar una excepció, en lloc de convertir-se automàticament en pel·lícula o sèrie.

La transformació haurà de crear una entitat `MediaContent`, de manera que també s'apliquin les validacions del domini.

**Recordeu:** el DTO no és responsable de llegir el fitxer JSON. Aquesta funcionalitat s'implementarà posteriorment a la capa de serveis.

### 5. Proves unitàries

#### 5.1 Catàleg de proves

Abans d'implementar les proves, elaboreu un **catàleg de casos de prova** que reculli les comprovacions previstes per a les classes `MediaContent` i `MediaContentDto`.

Per a cada cas de prova, indiqueu:

- Identificador del cas de prova.
- Classe o funcionalitat que es vol provar.
- Objectiu o descripció de la prova.
- Dades d'entrada i condicions inicials.
- Resultat esperat.

El catàleg ha d'incloure tant **casos vàlids com casos incorrectes i valors límit**, per comprovar les funcionalitats i les validacions establertes.

#### 5.2 Execució i registre de resultats

Implementeu els casos de prova mitjançant `flutter_test` i executeu-los.

Completeu la documentació amb el resultat de cada prova:

- Resultat obtingut.
- Estat de la prova (superada o no superada).
- Incidències detectades, si n'hi ha.

Els resultats registrats han de correspondre als casos definits al catàleg i a les proves realment executades.

**Important:** conserveu el catàleg de proves, el registre de resultats i el codi dels tests, ja que formaran part de l'avaluació del RA8. En aquesta fase encara no cal fer cap lliurament.

### 6. Seguiment de la pràctica

Aquesta tasca forma part del desenvolupament progressiu de **MediaTracker** i **no requereix cap lliurament en aquesta fase**.

Comproveu que el codi funciona correctament i que enteneu les validacions i les transformacions implementades.

**Conserveu tot el treball realitzat**, ja que l'utilitzareu i ampliareu en les tasques següents. El lliurament del projecte es farà quan s'indiqui.

---

## Progrés

| Apartat | Estat | Detalls |
|---|---|---|
| Estructura del projecte | ✅ Fet | Carpetes `app/`, `ui/`, `domain/` i `data/` segons l'arquitectura demanada. |
| 1. Entitat `MediaContent` | ✅ Fet | Enum `MediaType` (`movie`, `series`), 10 atributs `final`, constructor amb paràmetres amb nom, sense herència. |
| 2. Validacions del model | ✅ Fet | `ArgumentError` per a `code` no positiu, textos buits o només amb espais (mètode `_validateText`) i regles específiques de pel·lícula i sèrie. Sense `assert`. |
| 3. Fitxer de dades JSON | ✅ Fet | `assets/data/media_contents.json` afegit (12 pel·lícules i 8 sèries) i declarat a `pubspec.yaml`. |
| 4. Classe `MediaContentDto` | ⏳ Pendent | `fromJson`, `toEntity()` i conversió de `releaseDate` i `type` ("P"/"S"). |
| 5.1 Catàleg de proves | ⏳ Pendent | |
| 5.2 Tests amb `flutter_test` i registre de resultats | ⏳ Pendent | |

**Diferències detectades entre el JSON i l'entitat:** els noms dels camps coincideixen; només canvien els tipus de `releaseDate` (`String` → `DateTime`) i `type` (`"P"`/`"S"` → `MediaType`).
