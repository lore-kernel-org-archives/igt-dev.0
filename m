Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6F7606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 06:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=St3iqqm5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB2BD10E338;
	Thu,  3 Dec 2026 06:34:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76CC810E105
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 06:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796279580; x=1827815580;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XRAnTIQHz4gPbGhZvO0uQPIjlNj1WIfguzxbDe7SI8k=;
 b=St3iqqm54IL+316exeJgaJnN1HyNiWG4Th35ZQJDMroyWR3G7QwQ3QRf
 9s3Tqmoi0+G0h98oFS8bXpe4NmnCbY+kHODpMNuw+Wz6Xko7Y2q3C0BEm
 DlDQ4cqEOhGMbNCSDxlPP+KPLyF4fal4pnoeOgFAmFRuWyMyMP7hLo5bN
 A6IgL8YRVG8lHzs5oQQ4+wQXngR8jpOE8+rpoBypB/6N8k/MAYvosBcxJ
 2UIeB23FQmnKzKnvMeJNmgbunfS10pRvKOFIbEuXj4JYusAifL8hfmXAA
 MYKbBnYrVioeqns0Tmqjtn5LOr2wTavPNzCS7w3NWYm9+hGI1PGV/JWax g==;
X-CSE-ConnectionGUID: Fh082nOITCefIb2EG7CBnQ==
X-CSE-MsgGUID: 1c43AYhYRAKc/fMdObJptA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5105754"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5105754"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:33:00 -0800
X-CSE-ConnectionGUID: 7QWAZ9pyR7e9chAUpIX4sw==
X-CSE-MsgGUID: g8EtT8fIRQacKKDcM2iEWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="15705536"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:32:59 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:32:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:32:58 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.52) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:32:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gEQBzsI/x2VAXS4WPFfG441uHsPH+rWmxKr3S5fjSOz5sYkZjlxQd0lEdrtsHdht6bNeRBSxCzWFteh1vZ9NZrWoSbkP8bvT5Ro7/DMj31ZPOGAiKdnDpyv8ZVt/o5BYpmvMzres+t7hK35QW//YFKSugqh8Lm+O4NoivkY6PtNKLKsvMHd8Hrml0jxGGb89fHqHRidcJGur+8OSMotKZbjWQUWKMoWP7MdOqrSTaf9FW5bzkLjXl96n9o7Ut/sVdw+5d+XDRShdSctF4QERgSqxaBtR4NWVUl6ukGXhGxPQqu9N5dBhXSbhbbfoYhT6DVhQ2hyQ8c5ifEHIbBIhfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XRAnTIQHz4gPbGhZvO0uQPIjlNj1WIfguzxbDe7SI8k=;
 b=xFN1kH66f68aCxcwXwVaUAgTsDFaAfn30qvjYXRxEl4RduWn5gM2NM7XtczjsA4HaWLeuaz8DFTlP1/TnrZcFRbrWGbBr4f6oM4StSx23+ejcgbo8cU3sU/IpPkSxRmESpTin3dzwlYXqfllUeWVqIK4FdDU1wlNjc+LhzM7ziW2rfDFqq4NsZNfLPIpn1ns0Gy0c5zKIZLc6FUD3MIznj4zb3KZQRuZwY2pHGrkO6RrVeAjIMjuLWLLKy3cYpj1JraeUOMLdLIC3iVTRo++G7tgnzR/rEY7byahU0G0cJHpswAr+AS0zpXoyFFhXMKSvQsCBTvU9REL6ax7aezi/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB8434.namprd11.prod.outlook.com (2603:10b6:610:176::19)
 by SN7PR11MB6994.namprd11.prod.outlook.com (2603:10b6:806:2ad::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:32:48 +0000
Received: from CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc]) by CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:32:47 +0000
From: "Dandamudi, Priyanka" <priyanka.dandamudi@intel.com>
To: "Thomas, Sobin" <sobin.thomas@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>, "Sharma, Nishit" <nishit.sharma@intel.com>
CC: "Brost, Matthew" <matthew.brost@intel.com>, "Konieczny, Kamil"
 <kamil.konieczny@intel.com>
Subject: RE: [PATCH i-g-t v9 5/6] tests/intel: Add threaded random-size
 allocation stress tests
Thread-Topic: [PATCH i-g-t v9 5/6] tests/intel: Add threaded random-size
 allocation stress tests
Thread-Index: AQHdghQqN0ltmf0vyE215RGvqRsujLdK2+pw
Date: Thu, 3 Dec 2026 06:32:47 +0000
Message-ID: <CH3PR11MB84349AA412D551C00BBB02328D4B2@CH3PR11MB8434.namprd11.prod.outlook.com>
References: <20261202041809.713401-1-sobin.thomas@intel.com>
 <20261202041809.713401-6-sobin.thomas@intel.com>
In-Reply-To: <20261202041809.713401-6-sobin.thomas@intel.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB8434:EE_|SN7PR11MB6994:EE_
x-ms-office365-filtering-correlation-id: 2c59532d-61c6-4298-9319-08df51073f53
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|261028144727099003|38070700021|10067099003|56012099006|261022105027099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|18002099003|22082099003|10086099003|11063799006|4143699003;
x-microsoft-antispam-message-info: V+/ELtfljjDb5JJTqjNFFKw1nQxesdBNF54Y/AZbc5Y7hed9atttzWfBfhpg0ILXb7KuTxZWuqmb4eiIgb2liHVVnPmH2Mr3qX/xLkGe9b6pOEWwnUnjS0mZelxCq5q1AxRT529pZDOLPNxEbt3NosbWOeAqpuUhv3GO9FGZL9qw+jg/KnBtIhhgkkRMTaa0w+To9Cd6F4iXl/eiqQPX0jkwNYKMkyOfdbQsdYS9N10d8qeSNXa53K0npliDzpWeh9pK5U9KoScrEGjA+rGBkP9HzfbzeR6d669QpOKRI3Vh6IsvvJK+p/ielY3lPuEi/W++V75/OPuBOY6Y7sAXHfjMRVU0Os3g+ucxikdg2WvmSxS9w4zvyE/5jOL8NLDVHJMIp5/obXLx9V4WHxIo9Ne+gj4yuQVPZ+9L0e9E19HNluh2feTuFK089z+b6eFkYs8oNonwSIOQR731+R+/l6OkfdSjWRdDSpZnTt366jaVsqfzB4oU7MpamGHNkyh3oEKSLcDvg0jBTKG1opfPq/Oa2TMRtPNKpOJNBKu0uWfoFNox/PLxE6ATGQjotfp4LnmKvgsX+munDUByHRFJa/TiopK/Yy59e7mm7GLSNctZXIS20/kD6I80WeroLVDhvk6qVLX2+RF59/YQePzA2slQ69sZ/mTVPUItILBynUmq4Kkkb/5Jvsw3i8OoxNPByvnB2kvqpIoqbSlvZMpw7MlVFClVcLo0FOriteXFeac=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8434.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(261028144727099003)(38070700021)(10067099003)(56012099006)(261022105027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(18002099003)(22082099003)(10086099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?t4k3XJjOnpK69TD9diHo+LtSm3gSaFvrcSiV9V0lYgk5hfKyQ0ddkRXvnTiV?=
 =?us-ascii?Q?N0P7ROF2uDt7+Hu/veSrps6xDACfH+SCIqJkTN8z3ibB6737FfsZzxyjMAf7?=
 =?us-ascii?Q?wbDUYtSNnlcomHNS0z5G2IDvFFEQdc3ATYA3xbyv9FalCbqBHGd+RVOIOjgE?=
 =?us-ascii?Q?5qTTGi7eAvpgKbg4DEhENh/vJzXLBJANELUWIfQDtr8poIo179Uxv4Zx9OZg?=
 =?us-ascii?Q?DIF71RuuPh4zk6GJGumIa0Zm3YitjcN6ZC00JyxQxgC/yCpBjdzxfgC4/npQ?=
 =?us-ascii?Q?vUHvt7GhGw6d8TnA20z0vmnZ3elkK8uNdSMBFquvs4XN9oC/MM3LDqXuR3nG?=
 =?us-ascii?Q?aW/Q50BXR/65ybzTdCa0fROXWVMJunFMAiQU7ASZgjQelVAbMI8aaEaN5CZ0?=
 =?us-ascii?Q?3rbzhghtMBpakAbx6gv4IPlAEcICspeGDihtrmASGZKgWiBtxXElylMaW76/?=
 =?us-ascii?Q?guogn+8MSP9UokbOcr/ao+xLtWY5Ur4yevKdcvWqQ2WjIxB71dpyVcXTUUiz?=
 =?us-ascii?Q?Xvv5PHPY3tmwGml/lD0aAoo0g6a1wUJ3vezhzj7nK5JTBQAK65j4a7T0fi72?=
 =?us-ascii?Q?xTM9i6Q35OfuYZp9ii4q3LoAxkRNsDY0l8b4OBZHGL43435pAtC43cv6H3J9?=
 =?us-ascii?Q?Hxh6V8aLsc5evMnNFdSYUDjNcIsP0bH4b9j/r9TuAjNlMmnDrnegYFJSReZn?=
 =?us-ascii?Q?4jRNdKeaawMNrE+GDPcdHTqjen3ain+LArTgKw03vICbS4nq+FQFGfAormzv?=
 =?us-ascii?Q?S9o5ApbkzcWpex7eyl1Ka/7K8MhpHC6mPk1/EdgBIDa/zs8Vj7vNSw+ksJT5?=
 =?us-ascii?Q?QdDpGVxmIX6VQBo5YXp/Tp8c87oUTG7F8z5p4aiAAh11cBGqA11tW8rfQ9Aj?=
 =?us-ascii?Q?Sw9jNVyxelvgXPy/WedkKXsjFCgt7EJH9sI9sD5KmELOWpXZirZWAmECR+MR?=
 =?us-ascii?Q?znYRSbE8mfVzKcweh2WO+B5AheG3YK3Ac7ZWbWG0Z49jecULO1vuO/nQ3zGW?=
 =?us-ascii?Q?7d6aoDhvuvg36P6H5L3Q4RcWelN4tEff/UG2r9k5GRmbVOXu99W3tSwq2mVH?=
 =?us-ascii?Q?hrzEf7Yb5qkTDvT/HpG/7cSg1GfYFt84UH0b5uy1sR5VPU3pDoIWML50TVAn?=
 =?us-ascii?Q?uwqqQTMjhS2obG5hPh7txJRbW71DP9xj5wbLrfDS/09BCSG1G9azE8ofruIO?=
 =?us-ascii?Q?BVcmgDvvkPX1iDETCn6YNqd+j1vjT38H9n4ot/eoidoKRFlSaGKXYAn6Ic7F?=
 =?us-ascii?Q?S93uWUl/O/ZeTqJaTgCyQXr4nlQJHWkttdrAuoDhm6LHWIxAc33FyY4O+/Pr?=
 =?us-ascii?Q?/PjNluq63Uwvvly6y/JFHh45Wnbi8HtHm0YehV4YYvpBM/IQ2KJHmHMpfLWZ?=
 =?us-ascii?Q?5/2FUs37YsSM0UcspQUgIzsKt+TxoxUAowDKkNQwXbBnS7fatbeE2JzdSKEA?=
 =?us-ascii?Q?sZsdPArUI//Cl3o6bw346BF5stFZaIC+YcDAg4jcah0QKNqqKuaQSZH4u5fi?=
 =?us-ascii?Q?AA2S5VTVfI2ETbST2StpovRr4IVmsDOeslVwtzsxE0lSbHQm9YHM+P9Z6IHP?=
 =?us-ascii?Q?yFlKT2DaOc6dK/QgePBCggSWqn/yKzpcn+OyzWPJ7dg66QCu+YA8mm5Kqk/t?=
 =?us-ascii?Q?CgQzgL/mQpjJzBZNom3RDAaMNKm+g6lMDu61/mZVbt43ulO0rXfugfBv2SAp?=
 =?us-ascii?Q?KgYF9gNyuaWeKOkzl6X/q38vCgWiAngQNddzbN6YbX+rfLQwxYRudVSzFqtx?=
 =?us-ascii?Q?Eyz9j5EvMA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: TQkcl5AyTuf8uW1dlBwgxJ+V1ZQre0dqmrvOXmFp5E7/VNG1+vjSZlSBvHZIFUYPUCdcWR9AkSN2iIIfON5aXrgIKPywF5a8QRfatoxuu985PPVLM6FNxOJhAB5jOFKYbfnRui9wo0FC2n2nSGUrL5I4XQ29ZLWFTrwPG5EswMMPDpEEfHxsruaJ1CNqJsLLBx64Gg5hMN3w43+GqoBNpsgI4wxYSks5XahE5lGY5CPg1HviF5XoD/DaNrCuARSfb4UaC00iapISYwrni3p0B7Fh0ZJqEq7LpX+UwJaLBbE5gCCc5Kq8pnrr0ceRKsi5k11M+vPTr0T6XQMEkcrNPg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8434.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c59532d-61c6-4298-9319-08df51073f53
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:32:47.8233 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iNLjEr7AQ9lAd3ffQ7pMb+HIN5WQSHPNfwfxVUiIylKU2xPyhsO1MmDzqiWRDMaQwTBoS4wyrEtXrWp6P5/9qAIFtEp3gGb5DfCDO0gh+9U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6994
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Thomas, Sobin <sobin.thomas@intel.com>
> Sent: 02 December 2026 09:48
> To: igt-dev@lists.freedesktop.org; Sharma, Nishit <nishit.sharma@intel.co=
m>;
> Dandamudi, Priyanka <priyanka.dandamudi@intel.com>
> Cc: Brost, Matthew <matthew.brost@intel.com>; Konieczny, Kamil
> <kamil.konieczny@intel.com>
> Subject: [PATCH i-g-t v9 5/6] tests/intel: Add threaded random-size alloc=
ation
> stress tests
>=20
> Add a new TYPE_THREAD test mode that creates a worker thread per availabl=
e
> engine and performs random-sized BO allocations concurrently.
>=20
> Each thread creates its own VM and execution queue and exercises the exis=
ting
> allocation path with both aligned and unaligned bind addresses.
> Additional variants cover leaked bindings.
>=20
> These tests provide additional stress coverage for concurrent BO allocati=
on and
> VM bind activity across multiple engines.
>=20
> v6:
> - Use rand_r(seed) instead of rand(). (Priyanka)
> - Advance bind VA per transaction. (Priyanka)
> - Use engines[i] instead of engines [i%n_found]. (Priyanka)
>=20
> Signed-off-by: Sobin Thomas <sobin.thomas@intel.com>
> ---
>  tests/intel/xe_bo_alloc.c | 167 +++++++++++++++++++++++++++++++++++++-
>  1 file changed, 164 insertions(+), 3 deletions(-)
>=20
> diff --git a/tests/intel/xe_bo_alloc.c b/tests/intel/xe_bo_alloc.c index
> 2183dad16..bb87c20fd 100644
> --- a/tests/intel/xe_bo_alloc.c
> +++ b/tests/intel/xe_bo_alloc.c
> @@ -15,6 +15,7 @@
>  #include <errno.h>
>  #include <fcntl.h>
>  #include <sys/mman.h>
> +#include <pthread.h>
>=20
>  #include "igt.h"
>=20
> @@ -30,6 +31,8 @@
>  #define SZ_4K_SHIFT	12
>  #define MAX_ALLOCATIONS 50000
>  #define N_BOS_PER_BIND	10
> +#define GB(x) (1024ULL * 1024ULL * 1024ULL * (x)) #define
> +THREAD_VA_STRIDE GB(1)
>=20
>  /**
>   * SUBTEST: all-sizes-once
> @@ -69,6 +72,27 @@
>   * Description: Allocate and retain batches of 10 random-sized BOs, each=
 bound
>   * as a single array of binds, until VRAM is overcommitted, then validat=
e them.
>   * Test category: functionality test
> + *
> + * SUBTEST: threads-rand-sizes-50
> + * Description: Create and bind 50 random-sized BOs from the size table
> + on each
> + * engine, one thread per engine.
> + * Test category: stress test
> + *
> + * SUBTEST: threads-rand-sizes-50-unaligned
> + * Description: Create and bind 50 random-sized BOs from the size table
> + on each
> + * engine, one thread per engine, with bind addresses unaligned to BO si=
ze.
> + * Test category: stress test
> + *
> + * SUBTEST: threads-leak-binding-rand-sizes-50
> + * Description: Create and bind 50 random-sized BOs from the size table
> + on
> + * each engine, one thread per engine, leaving the binding in place.
> + * Test category: stress test
> + *
> + * SUBTEST: threads-leak-binding-rand-sizes-50-unaligned
> + * Description: Create and bind 50 random-sized BOs from the size table
> + on
> + * each engine, one thread per engine, leaving the binding in place,
> + with
> + * bind address unaligned to BO size.
> + * Test category: stress test
>   */
>=20
>  #define N_ALLOC_SIZES	256
> @@ -83,6 +107,7 @@ enum test_type {
>  	TYPE_ALL_SIZES,
>  	TYPE_RANDOM_SIZE,
>  	TYPE_ARRAY_BIND,
> +	TYPE_THREAD,
>  };
>=20
>  struct test_case {
> @@ -129,6 +154,20 @@ struct batch_data {
>  	uint32_t data;
>  };
>=20
> +struct thread_data {
> +	uint64_t va_base;
> +	pthread_t thread;
> +	pthread_mutex_t *mutex;
> +	pthread_cond_t *cond;
> +	struct drm_xe_engine_class_instance *hwe;
> +	int fd;
> +	int count;
> +	uint32_t vm;
> +	uint32_t flags;
> +	unsigned int seed;
> +	bool *go;
> +};
> +
>  /*
>   * Reserve a chunk of process address space to use as the VM bind addres=
s
>   * for a BO, and hand back a pointer inside it aligned either to bo_size=
 @@ -687,6
> +726,106 @@ static void all_sizes_once(int fd, struct
> drm_xe_engine_class_instance *hwe)
>  	xe_vm_destroy(fd, vm);
>  }
>=20
> +static void *bo_alloc_thread_fn(void *data) {
> +	struct thread_data *t =3D data;
> +	uint32_t q;
> +	uint64_t va =3D t->va_base;
> +	int i;
> +
> +	pthread_mutex_lock(t->mutex);
> +	while (!*t->go)
> +		pthread_cond_wait(t->cond, t->mutex);
> +	pthread_mutex_unlock(t->mutex);
> +
> +	q =3D xe_exec_queue_create(t->fd, t->vm, t->hwe, 0);
> +
> +	for (i =3D 0; i < t->count; ++i) {
> +		uint64_t size =3D alloc_sizes[rand_r(&t->seed) % N_ALLOC_SIZES];
> +
> +		test_alloc_size(t->fd, t->vm, q, t->hwe->gt_id,
> +				size, t->flags, va);
> +		va +=3D size;
> +	}
> +
> +	xe_exec_queue_destroy(t->fd, q);
> +
> +	return NULL;
> +}
> +
> +static void run_threaded_bo_alloc_test(int fd, int count, uint32_t
> +flags) {
> +	struct drm_xe_engine_class_instance *hwe;
> +	struct drm_xe_engine_class_instance **engines;
> +	struct thread_data *threads_data;
> +	pthread_mutex_t mutex;
> +	pthread_cond_t cond;
> +	bool begin_work =3D false;
> +	int n_found =3D 0, n_threads =3D 0, i, ret;
> +
> +	igt_assert(!(flags & LEAK_BO));
> +	xe_for_each_engine(fd, hwe)
> +		n_found++;
> +
> +	igt_assert(n_found > 0);
> +
> +	engines =3D calloc(n_found, sizeof(*engines));
> +	igt_assert(engines);
> +
> +	i =3D 0;
> +	xe_for_each_engine(fd, hwe)
> +		engines[i++] =3D hwe;
> +
> +	threads_data =3D calloc(n_found, sizeof(*threads_data));
> +	igt_assert(threads_data);
> +
> +	ret =3D pthread_mutex_init(&mutex, NULL);
> +	igt_assert_eq(ret, 0);
> +	ret =3D pthread_cond_init(&cond, NULL);
> +	igt_assert_eq(ret, 0);
> +
> +	for (i =3D 0; i < n_found; ++i) {
> +		threads_data[i].mutex =3D &mutex;
> +		threads_data[i].cond =3D &cond;
> +		threads_data[i].hwe =3D engines[i];
> +		threads_data[i].fd =3D fd;
> +		threads_data[i].count =3D count;
> +		threads_data[i].vm =3D xe_vm_create(fd, 0, 0);
> +		threads_data[i].flags =3D flags;
> +		threads_data[i].go =3D &begin_work;
> +		threads_data[i].seed =3D i + 1;
> +		threads_data[i].va_base =3D BO_BIND_BASE_ADDR + (uint64_t)i *
> THREAD_VA_STRIDE;
> +		ret =3D pthread_create(&threads_data[i].thread, NULL,
> bo_alloc_thread_fn,
> +				     &threads_data[i]);
> +		igt_assert_eq(ret, 0);
> +		n_threads++;
> +	}
> +	ret =3D pthread_mutex_lock(&mutex);
> +	igt_assert_eq(ret, 0);
> +	begin_work =3D true;
> +	ret =3D pthread_cond_broadcast(&cond);
> +	igt_assert_eq(ret, 0);
> +	ret =3D pthread_mutex_unlock(&mutex);
> +	igt_assert_eq(ret, 0);
> +
> +	for (i =3D 0; i < n_threads; ++i) {
> +		ret =3D pthread_join(threads_data[i].thread, NULL);
> +		igt_assert_eq(ret, 0);
> +	}
> +
> +	for (i =3D 0; i < n_found; ++i) {
> +		if (threads_data[i].vm)
> +			xe_vm_destroy(fd, threads_data[i].vm);
> +	}
> +
> +	ret =3D pthread_cond_destroy(&cond);
> +	igt_assert_eq(ret, 0);
> +	ret =3D pthread_mutex_destroy(&mutex);
> +	igt_assert_eq(ret, 0);
> +	free(threads_data);
> +	free(engines);
> +}
> +
>  static void run_gt_dynamic_subtests(int fd, const struct test_case *t)  =
{
>  	struct drm_xe_engine_class_instance *hwe; @@ -750,7 +889,12 @@
> static void run_gt_dynamic_subtests(int fd, const struct test_case *t)
>  /*
>   * Data-driven subtest matrix.
>   *
> - * Each entry becomes a subtest with one dynamic child per GT.
> + * TYPE_ALL_SIZES / TYPE_RANDOM_SIZE / TYPE_ARRAY_BIND entries become
> a
> + * subtest with one dynamic child per GT
> + *
> + * TYPE_THREAD entries are plain subtests: run_threaded_bo_alloc_test()
> + * already spawn one thread per engine, so it covers every engine
> + * by itself.
>   */
>=20
>  static const struct test_case test_matrix[] =3D { @@ -764,6 +908,11 @@ s=
tatic
> const struct test_case test_matrix[] =3D {
>  	{ "array-binds-rand-sizes-10-unaligned", 10, ARRAY_BIND | LEAK_BO |
> UNALIGNED,
>  	   TYPE_ARRAY_BIND, true },
>  	{ "array-binds-rand-sizes-evict", -1, ARRAY_BIND | LEAK_BO | EVICT,
> TYPE_ARRAY_BIND, true },
> +	{ "threads-rand-sizes-50", 50, 0, TYPE_THREAD, false },
> +	{ "threads-rand-sizes-50-unaligned", 50, UNALIGNED, TYPE_THREAD,
> false },
> +	{ "threads-leak-binding-rand-sizes-50", 50, LEAK_BINDING,
> TYPE_THREAD, false },
> +	{ "threads-leak-binding-rand-sizes-50-unaligned", 50, LEAK_BINDING |
> UNALIGNED,
> +	   TYPE_THREAD, false },
>  };
>=20
>  int igt_main()
> @@ -778,8 +927,20 @@ int igt_main()
>  	for (i =3D 0; i < ARRAY_SIZE(test_matrix); ++i) {
>  		const struct test_case *t =3D &test_matrix[i];
>=20
> -		igt_subtest_with_dynamic_f("%s", t->name)
> -			run_gt_dynamic_subtests(fd, t);
> +		switch (t->type) {
> +		case TYPE_THREAD:
> +			igt_subtest_f("%s", t->name)
> +				run_threaded_bo_alloc_test(fd, t->count, t-
> >flags);
> +			break;
> +		case TYPE_ALL_SIZES:
> +		case TYPE_RANDOM_SIZE:
> +		case TYPE_ARRAY_BIND:
> +			igt_subtest_with_dynamic_f("%s", t->name)
> +				run_gt_dynamic_subtests(fd, t);
> +			break;
> +		default:
> +			igt_assert_f(0, "Unhandled test type %d\n", t->type);
> +		}
>  	}
> LGTM,=20
Reviewed-by: Priyanka Dandamudi <priyanka.dandamudi@intel.com>
>  	igt_fixture() {
> --
> 2.55.0

