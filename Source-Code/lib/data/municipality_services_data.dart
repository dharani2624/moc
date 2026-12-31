import '../models/municipality_service.dart';

const List<MunicipalityService> municipalityServices = [
  MunicipalityService(
    id: 'birth-certificate',
    title: 'Birth Certificate',
    department: 'Civil Registration',
    summary:
        'Register a birth and obtain an official certified copy from the municipality records office.',
    steps: [
      'Collect the hospital birth report or midwife declaration.',
      'Fill out the Birth Registration Form online or at the Civic Help Desk.',
      'Attach parent identity proofs and address verification.',
      'Submit the application and pay the prescribed registration fee.',
      'Download or collect the certified Birth Certificate after verification.',
    ],
    requiredDocuments: [
      'Hospital birth report / discharge summary',
      'Parents government photo IDs',
      'Proof of residence (utility bill or lease)',
    ],
    estimatedTimeline: '7 working days',
    feeSummary: 'Standard fee: Free within 21 days; nominal late fee thereafter',
  ),
  MunicipalityService(
    id: 'death-certificate',
    title: 'Death Certificate',
    department: 'Civil Registration',
    summary:
        'Official registration of a death for legal, inheritance, and insurance documentation.',
    steps: [
      'Obtain the medical cause-of-death certificate from the hospital or doctor.',
      'Complete the Death Registration Form with accurate family details.',
      'Submit supporting identity and residence documents.',
      'Verify details with the Civil Registrar and collect the acknowledgment slip.',
      'Receive the certified Death Certificate copy.',
    ],
    requiredDocuments: [
      'Medical certificate of cause of death',
      'Applicant government photo ID',
      'Deceased identity proof (if available)',
    ],
    estimatedTimeline: '5–7 working days',
    feeSummary: 'Standard fee: Free within 21 days; nominal fee for extra copies',
  ),
  MunicipalityService(
    id: 'property-tax',
    title: 'Property Tax',
    department: 'Revenue Department',
    summary:
        'Assess annual property tax, view dues, and claim eligible early-payment rebates.',
    steps: [
      'Locate your Property Tax Assessment Number on a previous receipt.',
      'Verify property area, usage type, and current tax calculation.',
      'Apply any eligible senior-citizen or early-payment rebate.',
      'Pay dues online or at the municipal Payment Kiosk and save the receipt.',
    ],
    requiredDocuments: [
      'Previous property tax receipt or assessment number',
      'Sale deed / ownership document (for new assessments)',
      'Owner government photo ID',
    ],
    estimatedTimeline: 'Instant online • 10 days for new assessment',
    feeSummary: 'Varies by property area, zone, and usage category',
  ),
  MunicipalityService(
    id: 'water-supply',
    title: 'Water Supply',
    department: 'Water & Sanitation',
    summary:
        'Apply for a new domestic/commercial water connection, meter check, or billing update.',
    steps: [
      'Submit the Water Connection Application Form with property details.',
      'Attach ownership proof and latest property tax receipt.',
      'Schedule a site inspection by the Water Works engineer.',
      'Pay the connection and meter installation charges.',
      'Receive connection activation and your consumer account ID.',
    ],
    requiredDocuments: [
      'Property ownership or tenancy proof',
      'Latest property tax receipt',
      'Government photo ID and site sketch',
    ],
    estimatedTimeline: '14 working days',
    feeSummary: 'Connection deposit + meter fee as per pipe diameter',
  ),
  MunicipalityService(
    id: 'sanitation',
    title: 'Sanitation',
    department: 'Water & Sanitation',
    summary:
        'Request waste collection scheduling, drain maintenance, or sanitation clearance.',
    steps: [
      'Select the sanitation service (waste pickup, drain clearing, or inspection).',
      'Provide your ward number, street address, and contact mobile.',
      'Attach a photo if reporting a blocked drain or uncollected waste.',
      'Track the assigned sanitation crew via your service request ID.',
    ],
    requiredDocuments: [
      'Applicant contact details & ward/address',
      'Photo of the issue (optional for faster dispatch)',
    ],
    estimatedTimeline: '2–5 working days',
    feeSummary: 'Routine civic sanitation requests are free of charge',
  ),
  MunicipalityService(
    id: 'building-permission',
    title: 'Building Permission',
    department: 'Town Planning',
    summary:
        'Obtain approval for new construction, floor extensions, or major structural renovations.',
    steps: [
      'Prepare architectural drawings signed by a licensed engineer or architect.',
      'Submit the Building Plan Approval Form with land ownership papers.',
      'Pay the scrutiny fee and obtain acknowledgment.',
      'Complete site inspection and address any town-planning remarks.',
      'Pay development charges and download the approved Building Permit.',
    ],
    requiredDocuments: [
      'Land title deed & latest tax receipt',
      'Licensed architect structural & site plans',
      'No-Objection Certificates (if applicable)',
    ],
    estimatedTimeline: '21–30 working days',
    feeSummary: 'Calculated based on built-up area and zone classification',
  ),
  MunicipalityService(
    id: 'trade-license',
    title: 'Trade License',
    department: 'Licensing Department',
    summary:
        'Apply for a new business trade license or renew an existing municipal commercial permit.',
    steps: [
      'Verify business category zoning compliance for your premises.',
      'Submit the Trade License Application with shop address and owner ID.',
      'Attach lease agreement or ownership proof and NOC if required.',
      'Pay the annual license fee and complete inspection.',
      'Download or collect the official Trade License certificate.',
    ],
    requiredDocuments: [
      'Premises ownership proof or rent agreement',
      'Owner government photo ID & business PAN',
      'Property tax clearance receipt',
      'Fire/Health NOC (for food or manufacturing units)',
    ],
    estimatedTimeline: '5–10 working days',
    feeSummary: 'Annual fee based on business category and floor area',
  ),
];
