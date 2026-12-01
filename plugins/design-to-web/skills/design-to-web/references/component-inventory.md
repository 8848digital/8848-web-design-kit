# Component inventory (starter set)

The standard parts almost every marketing website needs. Start every manifest from this list: pick what the sitemap needs, then add new ones. When you build a new reusable component, add a row here.

Spec format, one line per component, so AI can generate it directly:
`Name` · purpose · **props** (`name: type = default`) · uses

The same row drives both sides: the artboard's `data-props` and the React component's `<Name>.types.ts` + `cva` variants (code name = design name without the layer prefix). Item types (`FeatureItem`, `StatItem`, `CtaLink`, `ImageRef`…) live in `@app/core/types`. Every interactive component also handles `disabled` and `loading`; every input handles `error`.

## Atoms (tokens only)

| Name | Purpose | Props | Uses |
| --- | --- | --- | --- |
| `Atom-Button` | Action link or button | `intent: primary\|secondary\|ghost\|link = primary`, `size: sm\|md\|lg = md`, `label`, `href?`, `onPress?`, `icon?`, `disabled`, `loading`, `tone = light` | — |
| `Atom-Link` | Inline text link with arrow | `label`, `href`, `showArrow: bool = true` | — |
| `Atom-Eyebrow` | Small uppercase label above a heading | `text`, `tone` | — |
| `Atom-Heading` | h1–h4 with the type scale | `level: 1\|2\|3\|4 = 2`, `text`, `align` | — |
| `Atom-Text` | Paragraph | `size: lead\|body\|small = body`, `text`, `tone` | — |
| `Atom-Icon` | Icon by name (`lucide-react` in code) | `icon`, `size: sm\|md\|lg` | — |
| `Atom-Badge` | Small status/category pill | `label`, `intent: neutral\|accent` | — |
| `Atom-MarkerRule` | Short accent rule under/above a heading | `tone` | — |
| `Atom-Logo` | Brand logo | `tone: light\|dark` | — |
| `Atom-Image` | Image with ratio and radius | `image: ImageRef`, `ratio: 16x9\|4x3\|1x1`, `radius: none\|md` | — |
| `Atom-Avatar` | Round photo or initials | `src?`, `name`, `size` | — |
| `Atom-TextInput` | Bare text/email/tel control (no label) | `fieldName`, `type`, `placeholder`, `value`, `onChangeText`, `hasError`, `disabled`, `isRequired`, `describedBy` | — |
| `Atom-Select` | Bare dropdown | `fieldName`, `options: string[]`, `placeholder = 'Select one'`, `value`, `onChangeText`, `hasError`, `disabled`, `isRequired`, `describedBy` | — |
| `Atom-Textarea` | Bare multi-line control | `fieldName`, `rows = 4`, `placeholder`, `value`, `onChangeText`, `hasError`, `disabled`, `isRequired`, `describedBy` | — |
| `Atom-Checkbox` | Checkbox + label | `name`, `label` | — |
| `Atom-Divider` | Hairline | `tone` | — |

## Molecules (atoms + tokens)

| Name | Purpose | Props | Uses |
| --- | --- | --- | --- |
| `Molecule-SectionHeading` | Eyebrow + h2 + lead | `eyebrow?`, `title`, `lead?`, `align = start`, `tone` | Eyebrow, Heading, Text, MarkerRule |
| `Molecule-CtaGroup` | One or two buttons in a row | `cta: CtaLink`, `secondaryCta?: CtaLink`, `tone` | Button |
| `Molecule-FeatureCard` | Icon + title + body (+ link) | `icon?`, `title`, `body`, `href?`, `tone` | Icon, Heading, Text, Link |
| `Molecule-MediaCard` | Image-top card (blog, case study, resource) | `image: ImageRef`, `eyebrow?`, `title`, `body?`, `href` | Image, Eyebrow, Heading, Text, Link |
| `Molecule-StatItem` | Big number + label | `value`, `label`, `tone` | Heading, Text |
| `Molecule-StepItem` | Numbered step | `number`, `title`, `body` | Heading, Text |
| `Molecule-TestimonialCard` | Quote + person | `quote`, `name`, `role`, `company?`, `avatar?` | Text, Avatar |
| `Molecule-PricingCard` | Plan, price, features, CTA | `name`, `price`, `period?`, `features: string[]`, `cta: CtaLink`, `isFeatured: bool` | Heading, Text, Icon, Button, Badge |
| `Molecule-FaqItem` | Question/answer (expandable) | `question`, `answer`, `isOpen: bool = false` | Heading, Text, Icon |
| `Molecule-FormField` | Label (with required mark) + control + error line | `label`, `fieldName`, `control: text\|select\|textarea`, `type?`, `options?`, `rows?`, `placeholder?`, `isRequired`, `error?`, `disabled` | TextInput/Select/Textarea |
| `Molecule-NavItem` | Header nav link (with active state) | `label`, `href`, `isActive` | Link |
| `Molecule-LogoItem` | One client/partner logo | `image: ImageRef` | Image |
| `Molecule-CompareRow` | One row of a comparison table | `feature`, `values: (bool\|string)[]` | Icon, Text |

## UI Components (molecules + atoms, not full-width)

Self-contained blocks that sit *inside* a section and are reused by more than one section. Most are interactive, so in code they are the `"use client"` components. Their root is `width: 100%` with no background band, container or section heading of its own; they take `tone` only to pick colours that read on the section's ground.

| Name | Purpose | Props | Uses |
| --- | --- | --- | --- |
| `UI-LeadForm` | Lead/contact form: fields (half/full width), privacy note, submit, success state | `fields: FormFieldSpec[]` (`{ control, fieldName, label, type?, options?, isRequired?, width?: 'full' }`), `submitLabel`, `successMessage`, `onSubmit?`, `isSubmitting`, `tone` | FormField, Button, Text, Checkbox |
| `UI-Accordion` | Expandable question list | `items: FaqItem[]`, `allowMultiple: bool = false`, `tone` | FaqItem |
| `UI-Tabs` | Tab list + one panel at a time | `items: TabItem[]`, `active`, `tone` | Button, Heading, Text, Image |
| `UI-TestimonialSlider` | Quotes, one or more per slide, arrows and dots | `items: TestimonialItem[]`, `perView: 1\|2\|3 = 1`, `tone` | TestimonialCard, Button |
| `UI-NavMenu` | Header navigation, collapses to a menu button on phones | `items: NavLink[]`, `active`, `cta?: CtaLink` | NavItem, Button |
| `UI-ComparisonTable` | Feature rows × columns, scrolls sideways on phones | `columns: string[]`, `items: CompareRow[]`, `highlight?: number` | CompareRow |
| `UI-PricingPlans` | Plan cards in a row with a billing toggle | `plans: PricingPlan[]`, `billing: monthly\|yearly = monthly` | PricingCard, Button |
| `UI-ResourceFilter` | Category chips + search over a list | `categories: string[]`, `active`, `query` | Badge, TextInput |

## Sections (UI components + molecules + atoms + layout)

All sections take `tone` (`light` · `subtle` · `inverse`) and are fluid with an inner `max-width: var(--layout-container)`. A section owns the band (background, padding, container) and usually the heading; the blocks inside come from UI components and molecules.

| Name | Purpose | Props | Uses |
| --- | --- | --- | --- |
| `Section-Header` | Site header + nav | `active` (nav key) | Logo, NavMenu |
| `Section-Footer` | Site footer | — (links live inside; site-wide) | Logo, Link, Text |
| `Section-HeroSplit` | Text left, media/form right | `eyebrow`, `title`, `lead`, `cta`, `secondaryCta?`, `image?: ImageRef`, `showForm: bool` | SectionHeading, CtaGroup, Image, LeadForm |
| `Section-HeroCentered` | Centered text hero | `eyebrow`, `title`, `lead`, `cta`, `secondaryCta?` | SectionHeading, CtaGroup |
| `Section-LogoStrip` | Row of client logos | `title?`, `items: LogoItem[]` | LogoItem |
| `Section-FeatureGrid` | Heading + grid of feature cards | heading props, `columns = 3`, `items: FeatureCard[]` | SectionHeading, FeatureCard |
| `Section-FeatureAlternating` | Rows of text + image, alternating sides | `items: { eyebrow, title, body, image: ImageRef }[]` | SectionHeading, Image |
| `Section-MediaSplit` | One text block + one image | heading props, `body`, `image: ImageRef`, `imageSide: start\|end` | SectionHeading, Image, CtaGroup |
| `Section-Stats` | Row of stats | `items: StatItem[]` | StatItem |
| `Section-Steps` | Process steps | heading props, `items: StepItem[]` | SectionHeading, StepItem |
| `Section-Testimonials` | Quotes | heading props, `items: TestimonialItem[]`, `layout: grid\|slider = grid` | SectionHeading, TestimonialCard, TestimonialSlider |
| `Section-CtaBand` | Dark band with heading + CTA | `title`, `lead?`, `cta`, `secondaryCta?` | Heading, Text, CtaGroup |
| `Section-Faq` | FAQ list | heading props, `items: FaqItem[]` | SectionHeading, Accordion |
| `Section-Pricing` | Plans side by side | heading props, `plans: PricingPlan[]` | SectionHeading, PricingPlans |
| `Section-Comparison` | Us vs them | heading props, `columns: string[]`, `items: CompareRow[]` | SectionHeading, ComparisonTable |
| `Section-Contact` | Form + contact details | heading props, `fields: FormFieldSpec[]`, `submitLabel`, `details?` | SectionHeading, LeadForm, Text |
| `Section-ResourceGrid` | Grid of media cards (+ filter) | heading props, `items: MediaItem[]`, `showFilter: bool` | SectionHeading, MediaCard, ResourceFilter |
| `Section-RichText` | Long-form text (legal, articles) | `title`, `updated?`, `body` | Heading, Text |
| `Section-Breadcrumb` | Path above a detail hero | `items: CtaLink[]` | Link |

## Page recipes (page types)

A recipe is the ordered section list for a page type. Pages of a type differ only in content. Optional sections are in brackets.

| Page type | Recipe |
| --- | --- |
| Home | Header · HeroSplit · LogoStrip · FeatureGrid · Stats · FeatureAlternating · Testimonials · [Faq] · CtaBand · Footer |
| Detail (product module, industry, role, use case) | Header · [Breadcrumb] · HeroSplit · FeatureGrid · FeatureAlternating · Stats · Testimonials · [Faq] · CtaBand · Footer |
| Overview / hub (Product, Solutions, Resources) | Header · HeroCentered · FeatureGrid (links to children) · [MediaSplit] · CtaBand · Footer |
| Comparison (Us vs X) | Header · HeroCentered · Comparison · FeatureGrid · [Testimonials] · CtaBand · Footer |
| Pricing | Header · HeroCentered · Pricing · Comparison · Faq · CtaBand · Footer |
| Listing (blog, guides, webinars) | Header · HeroCentered · ResourceGrid · CtaBand · Footer |
| Form (contact, book a demo) | Header · HeroSplit (`showForm`) or Contact · [Stats] · [Testimonials] · Footer |
| Legal | Header · RichText · Footer |
