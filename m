Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78972606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 05:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LlDM8ed+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FBFD10E166;
	Wed, 16 Dec 2026 05:52:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94BD510FFE1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 05:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797400286; x=1828936286;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=4JDWEDOHJjpn1p9ckQwUQArLdV2+mG8+noER1bbnh28=;
 b=LlDM8ed++CQhQG7QosTemOw6Fff6Pqs+eHxBHLJodTQ41X5wScwUQejZ
 8ALzrcW941KfQ0VurhR4pMPMtYMqZSTGtFPFc5Z9Ubk8kpllB38flloAP
 t6uC/53gxpxuOfC4QVBJiFc+Xqb9Xqs11/oY+Q9fZmbq0OqZ+0GYxBeWY
 g3eaTEVqTKQVIKhpROFEiPKIv2wD0jP2iDeEX+KA1Dj4UZk+X/9XKjFZB
 eW9VBrztEa2fhPlD2H9yD3hPKHm4ArDo78vO4FwuVNcsCA1kUj9atZh0A
 wFoqFvoJD3KSqTSmy1b4iKdgfwA44xQyJiB+XZyWFF/jWu2ULZ3u+Nb5B A==;
X-CSE-ConnectionGUID: 42Wh2lLLQZ+RxchdoQKkjA==
X-CSE-MsgGUID: 3c6uYoZnR4uIJtBoZ7/HrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6365312"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6365312"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:51:04 -0800
X-CSE-ConnectionGUID: hAX5UwFoTwa9FBnp8E8lXw==
X-CSE-MsgGUID: 3m2paVTFT7y3DPngMfZSPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17441297"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:51:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 21:51:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 21:51:03 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.5) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 21:51:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bGAI/ChR/c9gJVtvl/Y6ql+ZLX9NrXzVopx7uoz4aV+rD1BczN2lij9PwCaXY+vy2YsGo3dodPjOgacEgN7ldy8w0B5V7x1YFUPuxB588hVsQsepAC7MtsDmVYrQwCWWZKr57AsXykRlV+yezF353hXxCsM+3WtoiG81hU4aGWAxOXNwwWkxFJRoJawa9OB8YB1AaJoj4AFT0OhV5DB35g9JSd4tVh0pblMVmomAv1z1JOJqzXtDue2URfTir9oTrCdiLOM30a7uPIMM6e5fX8Tnbo95uQPme0Pl/VGTbbpzKI2VNEQpgKKXQCPSLbVqDR9MC7JXw18XhTWwTc1AJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4JDWEDOHJjpn1p9ckQwUQArLdV2+mG8+noER1bbnh28=;
 b=Voea5OJIV7cI2OyYjUr/nFtFWoUioi2fP4/yhtPxSrY7rWFVgBTeU8EMZ5UTJkTvZ6KS2y2L4Ygj5ASyz1oHCGtcICpskWKftHSRDiJuuAI+GD7kjNLz6PDgBciRb66vGiuiK+ZZ8LDp0a3P+xuRLoXCROJBneI1H6uAU04eWPN2nfqZKK2kQFNbM0d7nFkdzMS10yW+tYw9LWUWGIpKX584zKr22kQmkcEHb2RWJ4CmfL3NV5tV+EeMCU8hwPR6eihy8C9xrxUHt2vQN+F6xXhNPPKWqatv5gBAErz8A98dBTY9ZytCLBAx+q3zBM54mZ/dCEkIXmM26xlS1hdgWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB8434.namprd11.prod.outlook.com (2603:10b6:610:176::19)
 by LV0PR11MB783045.namprd11.prod.outlook.com (2603:10b6:408:601::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 05:51:00 +0000
Received: from CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc]) by CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc%7]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 05:50:59 +0000
From: "Dandamudi, Priyanka" <priyanka.dandamudi@intel.com>
To: "Thomas, Sobin" <sobin.thomas@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>, "Sharma, Nishit" <nishit.sharma@intel.com>
CC: "Brost, Matthew" <matthew.brost@intel.com>, "Konieczny, Kamil"
 <kamil.konieczny@intel.com>
Subject: RE: [PATCH i-g-t v10 4/6] tests/intel: Add array-of-binds random-size
 allocation tests
Thread-Topic: [PATCH i-g-t v10 4/6] tests/intel: Add array-of-binds
 random-size allocation tests
Thread-Index: AQHdi6O5TSgVBSHiNUajVwiG0LJ9H7dfKykg
Date: Wed, 16 Dec 2026 05:50:58 +0000
Message-ID: <CH3PR11MB843428BE7F24879478934B838D5E2@CH3PR11MB8434.namprd11.prod.outlook.com>
References: <20261214081815.801485-1-sobin.thomas@intel.com>
 <20261214081815.801485-5-sobin.thomas@intel.com>
In-Reply-To: <20261214081815.801485-5-sobin.thomas@intel.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB8434:EE_|LV0PR11MB783045:EE_
x-ms-office365-filtering-correlation-id: c7319134-9d69-40a2-8a7c-08df5b388f53
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|366016|1800799024|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: +chWrFQUbxSM8/6YwKxY5I/P+f2bzYMs3JQN9jcn7Lf57YLpTah4+68DCZB6G+VQQWVvXad+dxD3x1YJTOTNRrnf3ZbYophNqOtjAZIJ65VoaGz7zVXJDn33FBxvccP8r641pTLlItxdTPXPpImzPyjgjVA6vKmzj4EROEQ9hDv0itFROhZBGR2SiILG6mLKlF0JdvjGmS5a4urpKC7hKPGdOUqbj7crp74CJJO1aoCODgLeapKZpa5qjv45xeaXBid/LCSmFesfDWZ3D6D7xg8JdAFqjgFH9Elq/Fch1HYOX8g7rso/swcJyk4mIwjv64Xp84njH9p52KkZoi3iLpwSToPxhxxadjLcZxhmmNZtALBtLMhjwMKVLuFX3pWSUjQ2+IDtZoY/2viMbKKY838/EWVDKhXxbeXc53Ylx1L/6vjbN3La9kWGugwPq/NljYFDIEWy9STJRGjxDywgsFOCDSgdqkMetjU101QhNiwvse01ULYFYs5tJ5cbTLo1+tYf6+KGiasuWB6dpl5/ALgfljkom6gnc9KWHRxvLOpRgJpUhcxmN31Tu532XQMw4Spqkwk8O7fVNfAW8Zr4tB2gHYgfe9DfD1gjd9P9+qPlsLa4EguLIhmn8aPYadQun/z60DinZ6syA/vzC8klqvpPNcoWHYgK6S2fRGFPcKZxjOJMznQroIvy/NiA/D8Jr0KAFPJcV2DDpRNUTujLRlhIVVSAij00ecjM1Bf1PXE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8434.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PI6rgf2DnWuEqKyuEGDVWmEiYiJjdwVNce2v12quxuWvsgeP/WD/VSgU+3g6?=
 =?us-ascii?Q?sYRcXL/hHBg2v4IyArT2vGEIht66EvbEkGQpj8rdrLzG7gCIHYuhNAUF15CJ?=
 =?us-ascii?Q?qjuwuksblXnPvMx7dO/tdy6CLS4ZdI/VRMpZwu7OPGrq82bWC6CPNFzrPy5K?=
 =?us-ascii?Q?l9yqqbJcWHX7oKO4XtZDaFt6yUVt7+H/nKa/TswBd74lwMB8PWZ3KlXb39c0?=
 =?us-ascii?Q?s3Jz7cXHYFBK6m3kxPbow1X24+kmwJFKzi1mAWw0cCx1XKdDXR2H5neqxWQ+?=
 =?us-ascii?Q?tQpUavzLfuAFJeYEqCLuWFV/WKD8tqLO2CLSlz3stKsOdzOzBFBOeBl1I5pb?=
 =?us-ascii?Q?x1MIOJy8k4qL2M6kVgp0PO9b1VRvSYVaa+Snsm3Ve+prtSZB/TpD0nbfkFZb?=
 =?us-ascii?Q?eARfiNlrBwra/GxGjZGqBF7TrgOA2n9ZYuZfToa2keyvIi4w4sm24f/Wigu0?=
 =?us-ascii?Q?BvyprOs8pHmoXhtWAEU7kUO23yuyZb3uMm7r0xCh3HilgjRTgcZ6tSi8BOzt?=
 =?us-ascii?Q?wVZJ8McVOsokaHylwQLv5HtKx2H8mnl/qzJB7XHaA7X7BCFwYSBJXFjf9GBc?=
 =?us-ascii?Q?xUJoPnYK9o/IgBSg8hEVDAChYEqetCf3XAZYIXJTlHpykW9whmX6bNAlTxXB?=
 =?us-ascii?Q?WTdiLUaP/7Uw0qSubyV/G2WoLVhbA4mvA5PJZ+/QncAD8//jrfSeXgnAgyfi?=
 =?us-ascii?Q?NSkEliofwT69lvbzbR6p/YBbn0GycxXt0weIQwHP487jLXt7c3dM+zLL9oOL?=
 =?us-ascii?Q?X125aSfKiglPjrrL8UgamEEcRnt2kmPEuXz6swmIpDwtzHBS5ZlpIUYCyWWH?=
 =?us-ascii?Q?FEoY4mFYAkAkZp+yNYR4/gq7mWOUacVoKEMI5cYB2hz1i6eE48itgDVpBUC+?=
 =?us-ascii?Q?C5eFkhlc6dD1IJ6fxAWr6OcAgQL5zs4MxJ05DbKLtIOUQk/CNvJc/uksWVGc?=
 =?us-ascii?Q?CwG4MBiTpY3dPZ/7CpQ4kb/Z1/HwpF/udmOv7yWN8ftD+l7+inYw4hUvNEEs?=
 =?us-ascii?Q?l/Jv5gLOAveu3aiIM73rrMeBhzBcVCMysRhLeTNPgJEkb5s7+PUjQNnIZooQ?=
 =?us-ascii?Q?ddYcUwDSfISy+qq3aejJhTzNAzAEV1M2I88fNO3B9lJUg9DzbhdSe4XijYn5?=
 =?us-ascii?Q?PcBNckyYJ7uvpkJQofCx/6Q6LCRjbzhu8SSvkJf6aUTisOykdEpT5DW6WFEr?=
 =?us-ascii?Q?lXtMCqORL+DaVoWzSOx644CSVOaSEKj0YGcta7ZGk83I+SNZYbM0hZBv0XFT?=
 =?us-ascii?Q?8cBcQziJow2NpTb9iTUP8T26zawBlzOTkjqgzgEMowqPPnUheYnXK+973WWw?=
 =?us-ascii?Q?US6gd7loU1W+AO3ukyAQEjKghmbXuDuCQIQ7Yz170lrvbDiESRC6SfEL7Um+?=
 =?us-ascii?Q?FpBfFhIo6l5XfL5/w/i6ApdAHoI3hRnb+LiZp0FXLUWq1NmrIBpLJmT+iKaN?=
 =?us-ascii?Q?aNonpwg5qdVtbUAJYRWrQvkNhZ2I17p6YhngilYiGrs4ez6VUpQJ4dOmlNbw?=
 =?us-ascii?Q?L93+z1ZZeistZWlV0VYVFXHIemdhlNMLbcJPYEHi22hErRInooearye0WoCG?=
 =?us-ascii?Q?mj5zB1+on7QxIfUzvoJQ3tilsI8+lTHNC5+HAZR1n8cPzGhGafHUSw/M+hSQ?=
 =?us-ascii?Q?Kur/+5upjcwKNr6+IyiSEQ8M/9BwCnmfFwaueOeKEmkDFH7PCSiex4C3HtlV?=
 =?us-ascii?Q?rwk8JvUcuFjpU8sx9tuOORBy/Om4QbBcTnTzESCcICaj+GgY0cgVGajNtwU1?=
 =?us-ascii?Q?gvqe6UHPRMUAnjgGSPSBqCVyNH+ZSu/6nCu8q1pGNrPoIkMY18R0VlEO9Tww?=
x-ms-exchange-antispam-messagedata-1: 1zbiMxZioHkqiGmzlBzXJYyFYFmW9IPTDck=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: AywjVkvTnzmKO2rtRYBJhV4FM1OQF4Hjmo9OW6Oux19QfS5VRMyP/nCTuggVZbddRCt7CKsZKVMueV6B6t5wrzqjGyc0nMicuLWaK+E8FdUpZPrvmUbPKqHfA/2uczQrVquGkFwzK6N/fjMXpcNmXTL9EfBTE9ql9ozNvlfpA1Zp/xsRIzBw4nIdetU4zMuHmkCLH9la5mRz53mXF04/Q5ppAXA9WJ/0kxk2EQdYD7VL3E9S1OVtQF585ctqFM8OlYuDOJFKgZRNpJMEMr0ojhR6Ls+l5oUb+00t2p4NHOg/caQST2LhvdYJkot+DA4OBBJzCC+1L0mi3R4iidJFTA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8434.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7319134-9d69-40a2-8a7c-08df5b388f53
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:50:59.0613 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kaNRMdqPn9wWw+/nOAfBQriaz1erk01XVEgrjtCAfPxCaPm7YiyN4dbGZ7l9cdgfDCow/fdQlxEyIcMF7EkG5zP3cxplWEK9oEaeIKiTePI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB783045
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Thomas, Sobin <sobin.thomas@intel.com>
> Sent: 14 December 2026 13:48
> To: igt-dev@lists.freedesktop.org; Sharma, Nishit <nishit.sharma@intel.co=
m>
> Cc: Dandamudi, Priyanka <priyanka.dandamudi@intel.com>; Brost, Matthew
> <matthew.brost@intel.com>; Konieczny, Kamil <kamil.konieczny@intel.com>;
> Thomas, Sobin <sobin.thomas@intel.com>
> Subject: [PATCH i-g-t v10 4/6] tests/intel: Add array-of-binds random-siz=
e
> allocation tests
>=20
> Add new array-binds-rand-sizes-* subtests that allocate batches of random=
-
> sized BOs and bind them using a single array-of-binds operation.
>=20
> The new tests allocate 10 BOs per batch and exercise both aligned and
> unaligned bind addresses. This extends existing eviction coverage by veri=
fying
> that BOs with varying sizes can be bound, managed and evicted correctly
> when submitted as a single bind array rather than individual bind operati=
ons.
>=20
> Introduce alloc_random_size_bos_array_bind(), which mirrors the existing
> random-size allocation flow while grouping multiple BOs into a single arr=
ay
> bind submission. This is particularly useful for eviction testing where a=
 set of
> BOs needs to be resident or evicted as a unit.
>=20
> The tests are intended to provide additional coverage for array-of-binds
> handling under random allocation patterns and VRAM pressure scenarios.
>=20
> v6:
> - Replaced n_batches with loop variable i ( Priyanka)
> v7:
> - Optimized alloc_rand_size_bos function
> v8:
> - Added the test for evict in matrix for array-of-binds
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Sobin Thomas <sobin.thomas@intel.com>
> ---
>  tests/intel/xe_bo_alloc.c | 157 +++++++++++++++++++++++++++++++-------
>  1 file changed, 131 insertions(+), 26 deletions(-)
>=20
> diff --git a/tests/intel/xe_bo_alloc.c b/tests/intel/xe_bo_alloc.c index
> 2d96177f5..0d8e80205 100644
> --- a/tests/intel/xe_bo_alloc.c
> +++ b/tests/intel/xe_bo_alloc.c
> @@ -20,6 +20,7 @@
>=20
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> +#include "lib/intel_pat.h"
>=20
>  #include "xe/xe_ioctl.h"
>  #include "xe/xe_query.h"
> @@ -28,6 +29,7 @@
>  #define BO_BIND_BASE_ADDR	0x1a0000ull
>  #define SZ_4K_SHIFT	12
>  #define MAX_ALLOCATIONS 50000
> +#define N_BOS_PER_BIND	10
>=20
>  /**
>   * SUBTEST: all-sizes-once
> @@ -53,6 +55,20 @@
>   * SUBTEST: rand-sizes-evict
>   * Description: Allocate and retain random-sized BOs until VRAM is
> overcommitted, then validate them
>   * Test category: functionality test
> + *
> + * SUBTEST: array-binds-rand-sizes-10
> + * Description: Bind 10 batches of 10 random-sized BOs, each batch as a
> + single array VM_BIND
> + * Test category: functionality test
> + *
> + * SUBTEST: array-binds-rand-sizes-10-unaligned
> + * Description: Bind 10 batches of 10 random-sized BOs, each batch as a
> + single array VM_BIND,
> + * with bind addresses unaligned to BO size
> + * Test category: functionality test
> + *
> + * SUBTEST: array-binds-rand-sizes-evict
> + * Description: Allocate and retain batches of 10 random-sized BOs,
> + each bound
> + * as a single array of binds, until VRAM is overcommitted, then validat=
e
> them.
> + * Test category: functionality test
>   */
>=20
>  #define N_ALLOC_SIZES	256
> @@ -66,6 +82,7 @@ static uint64_t *alloc_sizes;  enum test_type {
>  	TYPE_ALL_SIZES,
>  	TYPE_RANDOM_SIZE,
> +	TYPE_ARRAY_BIND,
>  };
>=20
>  struct test_case {
> @@ -85,6 +102,7 @@ struct bo_group {
>  #define LEAK_BO			(0x1 << 1)
>  #define EVICT			(0x1 << 2)
>  #define UNALIGNED		(0x1 << 3)
> +#define ARRAY_BIND		(0x1 << 4)
>=20
>  /*
>   * Represents a single BO under test: its reserved VA range, the BO hand=
le,
> @@ -214,7 +232,7 @@ static void bo_alloc_release_va(struct bo_alloc *b)
>   * non-evict BOs are created VM-private, evict BOs are created external =
so
>   * they can be freely rebound after being evicted.
>   */
> -static void create_bo_arr(int fd, uint32_t vm, struct bo_alloc *bos,  in=
t n_bos,
> uint16_t gt_id,
> +static void create_bo_arr(int fd, uint32_t vm, struct bo_alloc *bos,
> +int n_bos, uint16_t gt_id,
>  			  uint32_t flags, uint64_t start_va)  {
>  	uint64_t alignment =3D xe_get_default_alignment(fd); @@ -244,11
> +262,7 @@ static void create_bo_arr(int fd, uint32_t vm, struct bo_alloc =
*bos,
> int n_bos,
>  	}
>  }
>=20
> -/*
> - * BIND step: bind one or more BOs as a single array-of-binds ioctl call
> - * (see __xe_vm_bind_array() above), replacing the previous open-coded
> - * xe_vm_bind_sync() called once per BO.
> - */
> +/* Bind BOs one VM_BIND each; signal only after the last */
>  static int test_bind_individual(int fd, uint32_t vm, struct bo_alloc *bo=
s, int
> n_bos)  {
>  	struct drm_xe_sync sync =3D {
> @@ -298,8 +312,76 @@ static int test_bind_individual(int fd, uint32_t vm,
> struct bo_alloc *bos, int n
>  	return 0;
>  }
>=20
> +/*
> + * Binds all BOs with a single array of binds VM BIND ioctl
> + * (n_bos must be greater than 1). Returns -ENOMEM/-ENOSPC
> + * to the caller under memory pressure; any other error
> + * fails the test.
> + */
> +static int test_bind_array(int fd, uint32_t vm,
> +			   struct bo_alloc *bos, int n_bos)
> +{
> +	struct drm_xe_vm_bind_op *bind_ops;
> +	struct drm_xe_sync sync =3D {
> +		.type =3D DRM_XE_SYNC_TYPE_SYNCOBJ,
> +		.flags =3D DRM_XE_SYNC_FLAG_SIGNAL,
> +		.handle =3D syncobj_create(fd, 0),
> +	};
> +	int i, ret;
> +
> +	igt_assert(n_bos > 1);
> +
> +	bind_ops =3D calloc(n_bos, sizeof(*bind_ops));
> +	igt_assert(bind_ops);
> +
> +	for (i =3D 0; i < n_bos; i++) {
> +		igt_assert_f(bos[i].bo,
> +			     "BO[%d] was not created before bind\n", i);
> +
> +		igt_assert_f(bos[i].bo_size,
> +			     "BO[%d] has zero size\n", i);
> +
> +		bind_ops[i] =3D (struct drm_xe_vm_bind_op) {
> +			.obj =3D bos[i].bo,
> +			.obj_offset =3D 0,
> +			.range =3D bos[i].bo_size,
> +			.addr =3D bos[i].gpu_va,
> +			.op =3D DRM_XE_VM_BIND_OP_MAP,
> +			.flags =3D 0,
> +			.pat_index =3D intel_get_pat_idx_wb(fd),
> +		};
> +
> +		igt_debug("Bind op[%d]: bo=3D%u size=3D%#llx addr=3D%#llx\n", i,
> bos[i].bo,
> +			  (unsigned long long)bos[i].bo_size,
> +			  (unsigned long long)bos[i].gpu_va);
> +	}
> +
> +	ret =3D __xe_vm_bind_array(fd, vm, 0, bind_ops, n_bos, &sync, 1);
> +	if (ret) {
> +		if (ret =3D=3D -ENOMEM || ret =3D=3D -ENOSPC) {
> +			igt_info("Out of memory while bind %d", ret);
> +			goto out;
> +		}
> +
> +		igt_assert_f(false, "Array VM_BIND failed: ret=3D%d (%s)\n",
> +			     ret, strerror(-ret));
> +	}
> +
> +	igt_assert_f(syncobj_wait(fd, &sync.handle, 1, INT64_MAX, 0, NULL),
> +		     "Timed out waiting for array VM_BIND\n");
> +
> +out:
> +	syncobj_destroy(fd, sync.handle);
> +	free(bind_ops);
> +
> +	return ret;
> +}
> +
>  static int test_bind(int fd, uint32_t vm, struct bo_alloc *bos, int n_bo=
s,
> uint32_t flags)  {
> +	if ((flags & ARRAY_BIND) && n_bos > 1)
> +		return test_bind_array(fd, vm, bos, n_bos);
> +
>  	return test_bind_individual(fd, vm, bos, n_bos);  }
>=20
> @@ -496,19 +578,27 @@ static struct bo_alloc *test_alloc_size(int fd,
> uint32_t vm, uint32_t q,  static void validate_bo_leak(int fd, uint32_t v=
m,
> struct bo_alloc *bos,
>  			     int n_bos, uint32_t flags)
>  {
> -	int i;
> +	int i, ret;
>=20
>  	for (i =3D 0; i < n_bos; ++i)
>  		check_exec_data(bos[i].map, bos[i].bo_size >> SZ_4K_SHIFT);
>=20
> -	/* Rebind to force migration back to VRAM, rechec */
> +	/* Rebind to force migration back to VRAM and re-read through the
> CPU
> +	 * mapping to confirm contents survived the eviction.
> +	 */
>  	if (flags & EVICT) {
> -		igt_assert_eq(test_bind(fd, vm, bos, n_bos, flags), 0);
> +		ret =3D test_bind(fd, vm, bos, n_bos, flags);
> +		if (ret =3D=3D -ENOMEM || ret =3D=3D -ENOSPC) {
> +			igt_info("Rebind of %d BOs failed: %d (%s),
> skipping\n",
> +				 n_bos, ret, strerror(-ret));
> +		} else {
> +			igt_assert_eq(ret, 0);
>=20
> -		for (i =3D 0; i < n_bos; ++i)
> -			check_exec_data(bos[i].map, bos[i].bo_size >>
> SZ_4K_SHIFT);
> +			for (i =3D 0; i < n_bos; ++i)
> +				check_exec_data(bos[i].map, bos[i].bo_size
> >> SZ_4K_SHIFT);
>=20
> -		test_unbind(fd, vm, bos, n_bos);
> +			test_unbind(fd, vm, bos, n_bos);
> +		}
>  	}
>=20
>  	for (i =3D 0; i < n_bos; ++i)
> @@ -531,14 +621,16 @@ static void check_leak_multi_group(int fd, uint32_t
> vm, struct bo_group **groups  }
>=20
>  static void alloc_rand_size_bos(int fd, struct drm_xe_engine_class_insta=
nce
> *hwe,
> -				int count, uint64_t vram_target, uint32_t
> flags)
> +				int count, int n_per_bind, uint64_t
> vram_target,
> +				uint32_t flags)
>  {
>  	struct bo_group **leaks =3D NULL;
>  	uint32_t vm, q;
> -	uint64_t vram_used =3D 0, bo_size;
> +	uint64_t vram_used =3D 0;
>  	int i, max_batches =3D (count =3D=3D -1) ? MAX_ALLOCATIONS : count;
>=20
> -	igt_assert(count > 0 || (flags & EVICT && flags & LEAK_BO));
> +	igt_assert(n_per_bind > 0 && n_per_bind <=3D N_BOS_PER_BIND);
> +	igt_assert(count > 0 || ((flags & EVICT) && (flags & LEAK_BO)));
>  	leaks =3D malloc(sizeof(*leaks) * max_batches);
>  	igt_assert(leaks);
>=20
> @@ -546,20 +638,25 @@ static void alloc_rand_size_bos(int fd, struct
> drm_xe_engine_class_instance *hwe
>  	q =3D xe_exec_queue_create(fd, vm, hwe, 0);
>=20
>  	for (i =3D 0; i < count || vram_used < vram_target; ++i) {
> -		struct bo_alloc *bo;
> -
> -		bo_size =3D alloc_sizes[rand() % N_ALLOC_SIZES];
> +		uint64_t sizes[N_BOS_PER_BIND];
> +		struct bo_alloc *bos;
> +		int j;
>=20
>  		igt_assert(i < max_batches);
> -		bo =3D test_alloc_sizes(fd, vm, q, hwe->gt_id, &bo_size, 1, flags,
> BO_BIND_BASE_ADDR);
> -		if (bo) {
> +
> +		for (j =3D 0; j < n_per_bind; ++j)
> +			sizes[j] =3D alloc_sizes[rand() % N_ALLOC_SIZES];
> +
> +		bos =3D test_alloc_sizes(fd, vm, q, hwe->gt_id, sizes,
> n_per_bind, flags,
> +				       BO_BIND_BASE_ADDR);
> +		if (bos) {
>  			leaks[i] =3D malloc(sizeof(*leaks[i]));
>  			igt_assert(leaks[i]);
>=20
> -			leaks[i]->bos =3D bo;
> -			leaks[i]->n_bos =3D 1;
> -
> -			vram_used +=3D bo->bo_size;
> +			leaks[i]->bos =3D bos;
> +			leaks[i]->n_bos =3D n_per_bind;
> +			for (j =3D 0; j < n_per_bind; ++j)
> +				vram_used +=3D bos[j].bo_size;
>  		} else {
>  			leaks[i] =3D NULL;
>  		}
> @@ -578,7 +675,7 @@ static void all_sizes_once(int fd, struct
> drm_xe_engine_class_instance *hwe)
>  	int i;
>=20
>  	vm =3D xe_vm_create(fd, 0, 0);
> -	q =3D  xe_exec_queue_create(fd, vm, hwe, 0);
> +	q =3D xe_exec_queue_create(fd, vm, hwe, 0);
>=20
>  	for (i =3D 0; i < N_ALLOC_SIZES; ++i)
>  		test_alloc_size(fd, vm, q, hwe->gt_id, alloc_sizes[i], 0,
> BO_BIND_BASE_ADDR); @@ -634,7 +731,11 @@ static void
> run_gt_dynamic_subtests(int fd, const struct test_case *t)
>  				all_sizes_once(fd, hwe);
>  				break;
>  			case TYPE_RANDOM_SIZE:
> -				alloc_rand_size_bos(fd, hwe, t->count,
> vram_target, t->flags);
> +				alloc_rand_size_bos(fd, hwe, t->count, 1,
> vram_target, t->flags);
> +				break;
> +			case TYPE_ARRAY_BIND:
> +				alloc_rand_size_bos(fd, hwe, t->count,
> N_BOS_PER_BIND,
> +						    vram_target, t->flags);
>  				break;
>  			default:
>  				igt_assert_f(0, "Unhandled test type %d\n", t-
> >type); @@ -656,6 +757,10 @@ static const struct test_case test_matrix[] =
=3D {
>  	{ "rand-sizes-100-unaligned", 100, UNALIGNED, TYPE_RANDOM_SIZE,
> false },
>  	{ "rand-sizes-leak-100", 100, LEAK_BO, TYPE_RANDOM_SIZE, false },
>  	{ "rand-sizes-evict", -1, LEAK_BO | EVICT, TYPE_RANDOM_SIZE, true },
> +	{ "array-binds-rand-sizes-10", 10, ARRAY_BIND | LEAK_BO,
> TYPE_ARRAY_BIND, false },
> +	{ "array-binds-rand-sizes-10-unaligned", 10, ARRAY_BIND | LEAK_BO |
> UNALIGNED,
> +	   TYPE_ARRAY_BIND, false },
> +	{ "array-binds-rand-sizes-evict", -1, ARRAY_BIND | LEAK_BO | EVICT,
> +TYPE_ARRAY_BIND, true },
>  };
Please try to send the changes as new revisions instead of new series, its =
confusing to check.
LGTM,=20
Reviewed-by: Priyanka Dandamudi <Priyanka.dandamudi@intel.com>
>=20
>  int igt_main()
> --
> 2.55.0

