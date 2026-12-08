Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8BD606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jg1aPCes
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1B8110E76C;
	Tue,  8 Dec 2026 14:28:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0A2E10E76C
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 14:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796740040; x=1828276040;
 h=content-transfer-encoding:date:message-id:subject:from:
 to:cc:references:in-reply-to:mime-version;
 bh=noZOTYjSygajfz+qE6WIl2TEYUVjQ+s0e2HCg22Jzts=;
 b=jg1aPCesJhO8HqOWrl68UvoPOWyHWQ3jE20W25A135jm4zyy0tmBRBng
 sAAFDht7B/CswCijmfKUvzUyvsMsj3UaZl8G4iiEv5IvZDz/HSuUIEfzy
 iH19tkm+U7PqWriHNr92ZQLkqxcvIYH7J3whRjfRXRYLUyELHbZrZexol
 aZnpCD8iClnl+/4FhjHsuDzK/sjJDOzWDBI86bypuX1gfXQeUAG5q3fUr
 l7OwDCT4F67/7anlMyUVAXqE+Fc6stRFzQJOulXtZ9Cr2R3QUgbNKWiTA
 r4qq52d0klNpcv+l2pkfmE14tnUkj0eBbGFadHfAgJHH+zT9Rmw4VsDPf g==;
X-CSE-ConnectionGUID: Yb6wK8G/StmQDC0hwHRPEA==
X-CSE-MsgGUID: rFCw6fxITzuR5r15app7Ww==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5610853"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5610853"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:27:19 -0800
X-CSE-ConnectionGUID: BurNgDgITWmFihAi9KtTvg==
X-CSE-MsgGUID: g5YOgq6+RuuiLxCgWU9N9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14789845"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:27:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:27:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:27:19 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.3) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:27:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qg1W29RuQMOjWu21zOmO57Zeccnu7iMYAzazzA66C5oZMAqvRnW5BiIrBJVGJB46LBzm5wf7N4KXEQovyZEEJGAeZZNCFcUT5l0wHdyq+iV3dXs3U1m3OKx0pfKg7wgSS0d6pwB6ia45TTQ8wl1Yz3gwsAitrjn9QhmgZoRUJfeyJdI+/WDRyUq3t6/9aEreVyIpnVw5ybG9QgTJQQW99FTN4EvSpoPFr1K9+2zgV8yp+lAjGcYXBQuolaQdKhDvjCADbYZNhy09XUwoUNMvNl90/mQ1HbXXDQ0OCixEGoqP/5rxT06qwXx8YOdW1He7yZBPnhzgDSY7RMHzEv1MdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=noZOTYjSygajfz+qE6WIl2TEYUVjQ+s0e2HCg22Jzts=;
 b=Pq0rWPrbxudbrlP5oL89xdnSk4D+GQlW4jX1kcxwP52Jk8VLmvBhMKqrwqXJX5VUnHskotalArSkkua/eg9YdCrc+gVJBV8TmcSOyG1RYvmHpn+BhGmO7yUKcvJgTqF1vZroTrwcgAn8eLBaIpumEp5qq3QMfoTk/zPpQFE/STUBt8HKbAERM6yj4tHCJWK2aOGEhE/azlQ3OLqzT1EpCF00dtH3vZv5YbJYzo/m6NLd1E6T5FVEDIbkWAP364b5FHNiD+4SsoZShXqGmifhfqY5bByNAIbH0Ltk5MaxVoxXML6QnOoUXzw6xDkqeVAjFkS9S8D0vHYDooTaKrOQ8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by CH0PR11MB8215.namprd11.prod.outlook.com (2603:10b6:610:182::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 14:27:09 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:27:09 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 15:27:19 +0100
Message-Id: <DNFF6QZOGZUG.14JWH2YY7CQ0J@intel.com>
Subject: Re: [PATCH i-g-t v3] tools/intel_gpu_top: Create fall through for
 VMs with passthrough
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>
X-Mailer: aerc 0.22.0
References: <20261208142222.139621-1-kamil.konieczny@linux.intel.com>
In-Reply-To: <20261208142222.139621-1-kamil.konieczny@linux.intel.com>
X-ClientProxiedBy: WA1P291CA0020.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::24) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|CH0PR11MB8215:EE_
X-MS-Office365-Filtering-Correlation-Id: 55c0876c-5f8a-40df-828b-08df553757d3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: jZwjhbQmBYN/32bZpV+BooStNtgUpnIaEgn51pRvFkhhYhuZWRitPkmWJkmu474v5Q71iOp8ybe1sVl+wVMHySwBfTtpQFakRvW5QUlzt+qvL7SRKFfw3DtvVnB0GjQQO365+11rl3OIY+QKm28JpAas6Lj5HBf2AQwaXRpCi2N2kLK1LfhWwOhkD8xKyJx9uche6Hc43jEfSJrs/qcgEpq717lW4sPxyIxpju2Ab3kmUSdwd1pVFZlglWz91B5ulXD+nteN/U7qDKU69e9tYXcMdBDRHbrWLs1ket7M64dI6XTWgGx4EwHb+bKF2fAvXU8tGqfoQc/pck6vec/vdVkAIIgIUwkzj/UyhLh2l3xjm3T6hrEtW01oTqKBKPAhlLkUIaENaWlXs8rj4IxShskEOa004NMmHsyP72ZCr1I6BZOTV25Jcsa9wv8ZXVfwXsnvWaZZMLWm9OiIHXa0px+gKyner5Fj1W1HJkGEkSckDPRBuj4kTVuZONDSXIuhiUFi5NaiUzokZ07LzxXSX0OBgI3pbltkMzkLVRHn8Wn992pSqrLs7kQjepQeWb9XDfnbXzhl8QaovVJmcVci9sLhUQ2qGdBXM8NPaW8mBwxInNVW7cYtp+ROfAClZe5v
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z1NhWXJUdWdpankySjM2MWRsbFFOQjdrN2xoZnNoK3lLcjBhNWErUEs3UEhB?=
 =?utf-8?B?V1BpYkRDS00vZWxnejIwQzhCREdNRmxNL3JzMmFqYnlBSnBMSmh0dTZvdHpN?=
 =?utf-8?B?SlNvVmkrNXdEb0lCTyt0bUx0bnhIUS9HUVJQZU4zR2NDK3UwcW1WOVEzOFQ2?=
 =?utf-8?B?aDdoVmJGU0FFclZyYmV4WjMxYU5wWWpZellGSTlkenI0bzZaMHEzbFF4TVpY?=
 =?utf-8?B?aWJzTGdZeENNNGtpbEswVFdvMjVnb3p6TVRLZGpQVWZjc1d4Z1hhVGFyZ0NM?=
 =?utf-8?B?VEN4a2tjMEh0dmRLTEMyZjNqT21MbXNocEJUWFJjT01rWDZTdTUzbTh4eFls?=
 =?utf-8?B?SGZudS96aldtTlpqUnVJOUQydGRrZkl1QjM2YjNkck1PdjljbVBUeVFVRUlN?=
 =?utf-8?B?UHkyZEhUeWFvaGk3S2pOcjI1R1ltZlZLR0ZXNmxacTIwc3oyOW4raEVNLzhI?=
 =?utf-8?B?OTN2b1N6Umk0UmppMnR2VGhPRWdSOGQ1N3dqOFpBdHV3NHRSRG5RbFBOL1ZW?=
 =?utf-8?B?MDV1OC95QUQ2R0h3NEMwdm1hbEdqRGxWenNvaXBOMWYzM3U1U1dRRXEyeFMx?=
 =?utf-8?B?S0R2SE1jblFWUXR5bjhKYXNnbDgzMFdPajdGNEtpTC9IcGM1Nnp2WjRPTFkw?=
 =?utf-8?B?eUphUEpPS2F5UmhGQWNDaW1RTWxyVDhNMi9tMzE1NXB4TkV5YjFVdTNpK2V1?=
 =?utf-8?B?dm1TTnlaWWUzR1Yxa3h2MlN2UDhuQ0lkSE15UUlxUXYxUUNWdXJ3SjNKNkFL?=
 =?utf-8?B?SFU5L3hvSzgwUFFSM1ZHckFsd1lkdWJ1SXZ0UnlZTENaajV6ZW9GeW9NdW5V?=
 =?utf-8?B?RHFnbVRqdkJhV1lJTlh4MjhFbDNybWYzQUU3ajVoVllXVVVrdSsyT09PRzJR?=
 =?utf-8?B?MGl4cUNiZHFQRHhGMFpBTzhwMWc5K3NwV0lBTVFRaEdVZm1qR0tReFF2eU5X?=
 =?utf-8?B?eHo2NmxhNXJuVUhPRldtSUhSZFVpVTAzbTBJRkVUaUZmL1EveDYySzJMUGFo?=
 =?utf-8?B?T0hJR3lxdGFwcnZ2ZjNLNDZRTGxYMjV3VHdRNFdEK2VWc3VxaW9tUk9CT1cx?=
 =?utf-8?B?aGVlNHRWZmRuTnFoWEVWQk1PMUpzUi9tWXRnUFpoMDNMTGZuT3p5Z1VzOEZq?=
 =?utf-8?B?dm51WkkwUzJvZEFaaUpUWWZsQ1YxaUgyd0lZOVZOdHFJbGtMTTc4My9hSFN6?=
 =?utf-8?B?NVc1RDBHVWtMZUUzdFNYVDU3Vzd3b0c1bUhyYkxnNXh6ajVreFBhRDg3YVVU?=
 =?utf-8?B?WlB2ZFZLdnhicThsOHEvenJ4Z1M5TVB5dDgrOWV3M0VGbGlwMWV1dTVRYkRN?=
 =?utf-8?B?YkZTSStoVThWZWJyUUNXWTkwRGZQOGVxM2dIaWNZclAwMis0Uis2Q0VwTnRQ?=
 =?utf-8?B?VVBzREp6RU9HeHEvVVowU1ErMC8zaUtQZXBESkR1d2J1bUJ3dVF3NjRoQWdO?=
 =?utf-8?B?dm4vNFlZR0VIVENaMGtTL2ZMMzB3a3NwdHE2L1RISXBINGVyOVltWStWSjZn?=
 =?utf-8?B?K1BPdjYxM0ltU2F2NCtnN1ZyMFFUL2k3UEpiQnNrK0E5eVJOYUV2djdoUFBJ?=
 =?utf-8?B?OTBISmFjYnVOQm4rWGN2MGZYZnFYdUEwbVpZd0gxclJyeUx6U1hMMU1hc2dv?=
 =?utf-8?B?OU5PUGh5aDhOdDBMRk1oVVRRNUZlWERxZkwydjM2MFhlQjBzMnhFbmJjcTBy?=
 =?utf-8?B?T3A3M3BPbFRGa3FuRVRwa3NBNUZVZm1UUzNLcEI3NjlFdEZnZlRoZkFpaDNi?=
 =?utf-8?B?cmhrUUFLcml3T3JSdFVwdmJneGxMbFFuWW1oamU3YzBUdzVJaTBET0tiS05v?=
 =?utf-8?B?c1ZEZnl0ZnJNRXFkU3RRcTQ1Z2RIY1RZMEpSMXE5cDBxLy9ZQzk4bVM2SzZZ?=
 =?utf-8?B?NXVDZEduRUlZQjhOVFN4dEpTUUdIblY3RjVQZ214anRtRW8yOUtMNVFYRFZF?=
 =?utf-8?B?THEvanVVVG5QVlcybVR6YnN1ay9xdGIzWlRJcCt5WVZyTFphQTU0andxR1R2?=
 =?utf-8?B?RXNyb0pyS3hnOER0a3Z0dTlBd2pVTkhETk9uWm9XMXBMOFhveUE0TVNEeE9R?=
 =?utf-8?B?Z1FacjFjQkRoaE5oSStNQnY0cXdQUjErRk4vS3RhdXVqWC8yWjAzaFBqS0Zs?=
 =?utf-8?B?TDNSUUlyOE5jOEZ5VU1IcmpsdDNwOWx1ZUZKK0tlc2ZybEhpQWk3K1F1UTZK?=
 =?utf-8?B?USs4cFZSdmI4V28xVnNnSDhIcUZ6OHBzSEJWUjFCdlFBd05oeitDWFlkY2p0?=
 =?utf-8?B?LzJ4N29WcSt5RUxNM1V1eEw4QlNHWktodEFmNWJYeGdrRnJ3RGxmWFE0bDQ4?=
 =?utf-8?B?S2k1RzdaSU1rVTZGSDZnUDBOWUR4cERKb3FSTDVTR0ZBY05HZWZvTkh4bzFB?=
 =?utf-8?Q?nhcoLpALu0GqHfSI=3D?=
X-Exchange-RoutingPolicyChecked: PBss0WkzIieEewPvFr1sRoNjAscj/s0pXlwdvCHrjAg5NHwyXHzrtm4c58ZLh6QLihM1xIhRBQiJI/VO0UVdTfmM8KcowD+gdfnIKi838GSYl5tWC6LNU3pynQ6X3KAQUjLBrsZriN91lJlorRDsfJjbgpXh6v0HmoCKLKFsFgV+rjgnBBElRMLl9qIzOmgmx6ayQlWnx13jMTlly5nG+eCC+lYU6VWdj5Axj/sNdlbFKHZJkJ5LpunhLc21teQYNWjIGcTcPd8S/dBzr4PTTaiiP7DZXnL7eVSCbpFtGOFVmZFYFDkMG4qlvtDm8GpYtPp4pTYEyWu5BvVRyZnuDQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 55c0876c-5f8a-40df-828b-08df553757d3
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:27:09.5896 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0v4JJ7ez5MZZEYWNXsyy99RHNGBv9JUtpMEjgN4NwB96SwqrHUu7uIPidMboq6Mh5tvNkgHTFhnlSgWbI68VVc1S/WAZaz9OOrx3svcv+cY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8215
X-OriginatorOrg: intel.com
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 8, 2026 at 3:22 PM CET, Kamil Konieczny wrote:
> When using Virtual Machine/QEMU with passthrough, the iGPU could
> be undetected or the GPU device could have simple 'i915' name,
> instead of 'i915:BDF'. Create a fall through for such cases so
> intel_gpu_top can work on VMs.
>
> v2: add missing free, change description and subject (Kamil)
> v3: fix typo and use /sys/devices/ (Sebastian)
>
> Cc: "Zbigniew Kempczy=C5=84ski" <zbigniew.kempczynski@intel.com>
> Cc: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> Closes: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
> Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> ---
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

--=20
Best regards,
Sebastian

