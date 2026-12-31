import '../models/municipality_service.dart';

const List<MunicipalityService> municipalityServices = [
  MunicipalityService(
    id: 'birth-certificate',
    title: 'Birth Certificate',
    department: 'Civil Registration',
    summary:
        'Register a birth and obtain a certified copy from your local municipality civil registrar office.',
    eligibility:
        'Parents, legal guardians, or hospital authorities reporting a birth within the municipality limits.',
    steps: [
      'Collect the hospital birth report or attending practitioner declaration.',
      'Fill out the Birth Registration Form online or at the municipal Civic Help Desk.',
      'Attach parent identity proofs and proof of residence.',
      'Submit the application and pay any applicable late registration fee.',
      'Download or collect the certified Birth Certificate after verification.',
    ],
    requiredDocuments: [
      'Hospital birth report / discharge summary',
      'Parents government photo IDs',
      'Proof of residence (utility bill or lease agreement)',
    ],
    estimatedTimeline: 'Verify with local ULB (typically 7–14 working days)',
    feeSummary: 'Confirm current fee schedule with your local municipality office',
    officialReferenceLabel: 'National Portal of India – Birth Certificate Services',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
  MunicipalityService(
    id: 'death-certificate',
    title: 'Death Certificate',
    department: 'Civil Registration',
    summary:
        'Official registration of a death for legal, inheritance, pension, and insurance documentation.',
    eligibility:
        'Immediate family members, legal heirs, or authorized hospital/institution representatives.',
    steps: [
      'Obtain the medical cause-of-death certificate from the hospital or doctor.',
      'Complete the Death Registration Form with accurate family and address details.',
      'Submit supporting identity and residence documents.',
      'Verify details with the Civil Registrar and collect the acknowledgment slip.',
      'Receive the certified Death Certificate copy once approved.',
    ],
    requiredDocuments: [
      'Medical certificate of cause of death',
      'Applicant government photo ID',
      'Deceased identity proof (if available)',
    ],
    estimatedTimeline: 'Verify with local ULB (typically 5–10 working days)',
    feeSummary: 'Confirm current fee schedule with your local municipality office',
    officialReferenceLabel: 'National Portal of India – Death Certificate Services',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
  MunicipalityService(
    id: 'property-tax',
    title: 'Property Tax',
    department: 'Revenue Department',
    summary:
        'Assess annual property tax, view dues, and check any applicable rebates offered by your local body.',
    eligibility:
        'Registered owners or authorized occupants of residential, commercial, or vacant properties within municipal limits.',
    steps: [
      'Locate your Property Tax Assessment Number on a previous receipt.',
      'Verify property area, usage type, and current tax calculation on the municipal portal.',
      'Check eligibility for any early-payment or senior-citizen rebates.',
      'Pay dues through the authorized portal or Payment Kiosk and save the receipt.',
    ],
    requiredDocuments: [
      'Previous property tax receipt or assessment number',
      'Sale deed / ownership document (for new assessments)',
      'Owner government photo ID',
    ],
    estimatedTimeline: 'Varies by municipality (instant online for existing dues)',
    feeSummary: 'Determined by local municipal zone, area, and usage rates',
    officialReferenceLabel: 'National Portal of India – Property Tax',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
  MunicipalityService(
    id: 'water-supply',
    title: 'Water Supply',
    department: 'Water & Sanitation',
    summary:
        'Apply for a new domestic or commercial water connection, meter inspection, or billing update.',
    eligibility:
        'Property owners or tenants (with owner NOC) located within the municipal water supply network.',
    steps: [
      'Submit the Water Connection Application Form with property details.',
      'Attach ownership proof and latest property tax receipt.',
      'Schedule a site inspection by the Water Works engineer.',
      'Pay the official connection and meter installation charges.',
      'Receive connection activation and your consumer account ID.',
    ],
    requiredDocuments: [
      'Property ownership or tenancy proof (with owner NOC if tenant)',
      'Latest property tax receipt',
      'Government photo ID and site sketch',
    ],
    estimatedTimeline: 'Verify with local ULB (typically 10–21 working days)',
    feeSummary: 'Deposits and meter fees vary by pipe size and municipality',
    officialReferenceLabel: 'National Portal of India – Water Supply Services',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
  MunicipalityService(
    id: 'sanitation',
    title: 'Sanitation',
    department: 'Water & Sanitation',
    summary:
        'Request waste collection scheduling, drain maintenance, or sanitation clearance within your ward.',
    eligibility:
        'All residents, businesses, and institutions located within the municipality ward boundaries.',
    steps: [
      'Select the sanitation service (waste pickup, drain clearing, or inspection).',
      'Provide your ward number, street address, and contact mobile.',
      'Attach a photo if reporting a blocked drain or uncollected waste.',
      'Track the assigned sanitation team via your service request ID.',
    ],
    requiredDocuments: [
      'Applicant contact details and ward/street address',
      'Photo of the issue (optional, helps faster dispatch)',
    ],
    estimatedTimeline: 'Verify with local ULB (typically 2–5 working days)',
    feeSummary: 'Routine civic sanitation requests are generally free of charge',
    officialReferenceLabel: 'National Portal of India – Civic Sanitation',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
  MunicipalityService(
    id: 'building-permission',
    title: 'Building Permission',
    department: 'Town Planning',
    summary:
        'Obtain approval for new construction, floor extensions, or major structural renovations.',
    eligibility:
        'Legal landowners or authorized developers submitting plans compliant with local building bylaws.',
    steps: [
      'Prepare architectural drawings signed by a licensed engineer or architect.',
      'Submit the Building Plan Approval Form with land ownership papers.',
      'Pay the official scrutiny fee and retain the acknowledgment.',
      'Complete site inspection and address any town-planning remarks.',
      'Pay development charges and download the approved Building Permit.',
    ],
    requiredDocuments: [
      'Land title deed and latest tax receipt',
      'Licensed architect structural and site plans',
      'Relevant No-Objection Certificates (if required by bylaws)',
    ],
    estimatedTimeline: 'Verify with local ULB (typically 21–45 working days)',
    feeSummary: 'Based on built-up area, zone classification, and local bylaws',
    officialReferenceLabel: 'National Portal of India – Building & Housing',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
  MunicipalityService(
    id: 'trade-license',
    title: 'Trade License',
    department: 'Licensing Department',
    summary:
        'Apply for a new business trade license or renew an existing municipal commercial permit.',
    eligibility:
        'Business owners, proprietors, or companies operating commercial activities in zoned premises.',
    steps: [
      'Verify business category zoning compliance for your premises.',
      'Submit the Trade License Application with shop address and owner ID.',
      'Attach lease agreement or ownership proof and applicable NOCs.',
      'Pay the annual license fee and complete any required inspection.',
      'Download or collect the official Trade License certificate.',
    ],
    requiredDocuments: [
      'Premises ownership proof or rent agreement',
      'Owner government photo ID and business registration/PAN',
      'Property tax clearance receipt',
      'Fire/Health NOC (where applicable for food or manufacturing)',
    ],
    estimatedTimeline: 'Verify with local ULB (typically 5–15 working days)',
    feeSummary: 'Annual fee depends on trade category and floor area',
    officialReferenceLabel: 'National Portal of India – Business & Trade',
    officialReferenceUrl: 'https://www.india.gov.in/',
  ),
];
