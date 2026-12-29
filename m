Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A51A606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 04:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g2Ub4M0u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4153E10E449;
	Tue, 29 Dec 2026 04:22:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C201910E2AE
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 04:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798518096; x=1830054096;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WQKcMVs4UDxOyoonkHEFP7Ru33VIG1tXdb+zhJGtYnk=;
 b=g2Ub4M0u8MISetvFo0gJD5hy/rCuKV86ZJXrlC9mj42+5QmMoY+Pt5jE
 zZwI/QcP2FzNZTPmu0Uo2lrXOruM8EgaJ27IJEpzignEnZ4iqiSC7L+0s
 DwYgcnel0axL1LwwYp23vvDov4A4r+zFO2Xs2Q+LplftVu8/LCmzcrXKo
 ncl512X5kYfIYZRDUA4b2qzFeGMv2ZeMeJsoYJNWZn34Wp17ZdnGVAkvK
 iuGPuETI+SbMgKHTWt1HWdQ6HtDlX9sEDprA6DLSZ6r3Iwi9jWcILFifI
 BonCLra6bmY1NKgNyHhhl0LQ0ElEwaw7BtCnj60lL3qT2CMyuCDJzK+LD Q==;
X-CSE-ConnectionGUID: a8X848p/RbuM+p9akyp4yg==
X-CSE-MsgGUID: 2e0JNPEmQM+6V1KetjRCpg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="366722"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="366722"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 20:21:35 -0800
X-CSE-ConnectionGUID: 3hC8ocZYSNWim+pmicDUzA==
X-CSE-MsgGUID: i7XEBcOcTpumTbqIqvwmjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17031199"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 20:21:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 20:21:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 20:21:35 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 20:21:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G1Y6jj0uoXrcW9GW2fFJTYxCK7/kY25niOc3Q8VYFjQWgthl06Jp7FJQQ2nE6yNqdVGm6LutJf6bqv+UM1tDRJU88mJ7FuGusIRuTy0X3nV/VzQfp+Ic7rtvQLgMCMpzPlSR0jm4Qvs8HDjfuIuJg++CcUz1rBq0XOfmISsm2Rf+OjAu8C5C2bcrOXQ4vbpQSV1gxXJhhqpp5cFHSZhF3NrNSz3wy7Jf06MmcZz75CEtIVcwcbBBImxdiZNhZJsLgI548KOMyMCocOWv6DdY1LI4kRls79L3aVClRluH1gq2TieuI66irMbnwO5wFsPMkAUwVi47xVI4VQoBt/y2Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OhyKURtfere9AfASrYVKTlB/t89yUnbeolAkByMNcKw=;
 b=rjd24RhGxVQ+FqGjsGFijuGn50qBHI8NTNuV3k/V/sfNM/AMJ/RPGIJh2JehGpLswSmXP+WXiANtNsgUYL2rAmHBv69SSAoFfdLem7GME2J6NpgURvlD19CYICiM8H2Icx9cewnsqudeoLIHhFAqvcw7Zr93n6awOBhm7UHSoaZFeb2MoWloQE1LdJo58JhkDf3itGTGlNmLn6iKmDFN8L8JPhRDy57ZL2eBegWVaK7c+bnxK+/+wyvz+Ks9MvXybfEI/KzFsO/KjMMSwkB7o+ay5JidPOB++G7tx98eGN6+vsm2ovWGoWFqKE9K9dh//FWjM9AeRhGN0Z3y3ibGLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB8434.namprd11.prod.outlook.com (2603:10b6:610:176::19)
 by LVTPR11MB9887.namprd11.prod.outlook.com (2603:10b6:408:3c3::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 04:21:32 +0000
Received: from CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc]) by CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 04:21:32 +0000
From: "Dandamudi, Priyanka" <priyanka.dandamudi@intel.com>
To: "Girotra, Himanshu" <himanshu.girotra@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "Gandi, Ramadevi" <ramadevi.gandi@intel.com>
Subject: RE: [PATCH i-g-t] tests/intel/xe_prime_self_import: Add
 basic-dma-buf-mmap subtest
Thread-Topic: [PATCH i-g-t] tests/intel/xe_prime_self_import: Add
 basic-dma-buf-mmap subtest
Thread-Index: AQHdluHEugWplfljSUq6bpXsSDaGKrdzahxA
Date: Tue, 29 Dec 2026 04:21:32 +0000
Message-ID: <CH3PR11MB843437C16FAA86A29A625CE58D21A@CH3PR11MB8434.namprd11.prod.outlook.com>
References: <20261228154011.31611-1-himanshu.girotra@intel.com>
In-Reply-To: <20261228154011.31611-1-himanshu.girotra@intel.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB8434:EE_|LVTPR11MB9887:EE_
x-ms-office365-filtering-correlation-id: a0849a20-0cd6-489d-b52f-08df656337e1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022105027099003|261102130727099003|261009223027099003|11063799006|56012099006;
x-microsoft-antispam-message-info: Meua4ZGBiLQeDzNc84M45bXkgME21Cm+4hXHmdnA6OMxAD+GoCsiuCcWuIE8oVihPZ3T15tfeq5gGsulgMk265JyJ7dL7Bi+8wcX6vWeg6LMBGnmd2kWsg5byVz9ocyOc/YiEqr7sMwECutJp4zt1N2MlXOQhJMh+5BVKx3H9GkZ1So5lCDq7YwWHopjatwHublk+I5vdQJLQ2iObGNZ6oDxTa3uSF4/09jbXojR1N/TT68XoYnoxm9k/ZM08RBeTc/RFMUaFSMCNtFpibY2m6CA54ktO2S5jMguhDlDVbknylkls6sbUHOqus0KAVfTrM1/16DsO+OC6CnGDrrFzI47bAUFGEAnKAurApejcbKtIAozNOiILeMhPq0z8PAu4fLeYfBilSMB6ITHO7pIzOUAulpbIL5StqnOWZ7ihCzy1i/mku7nVX6BxGSU3ziH6kKn2S7MyhrMXXPPfIgmv/3hLkAujGUsxAlARH1oxeigizcsKVJoB0ZfF7ajJ/8aF8r768WJeJsDojcx+QLdrGvCP0dtTM24pGQG87C18A8bPEeu+AMEh0FDqYobmRVm6kE70fsu4t5ktDx44lWuREjYRu5CBfHSTlllgqe6JxfMWps49b9smLuhkipPebagZQr3Q2lvnK1kRN/66imO2GL5aHhTUNtvfQxbAbfzm+0l5xl2PfskBzYW5FyVIqBV0e0piqBWoZkLZ3VqJYJGvC3sKx/pU5FytYXHxYtC+ak=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8434.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102130727099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?TrR5A38HGHpKsiWoaXRiwARpzmPJ9SRBsrEvUMDGN7lTqtSRFojfC1MG1CjW?=
 =?us-ascii?Q?70ttBb1ManpYHoGpMHnDHZt6SP2QIUYdmXegO8WwslmccgcW2qHWvTfAKjWg?=
 =?us-ascii?Q?GGjsUZTRBnAf9QfIjMXSpMZoean9XwKh0p/Y0ZlIhHlugTgN3ZpHFY1jYM/Y?=
 =?us-ascii?Q?By+Q2K9jBr2P+MiUsSqasXxsD5nXBv3mzdL0BhGj8JMXrBBHDRwMnh1oUK/V?=
 =?us-ascii?Q?Rpry6ZkS/vEtYArnjsCa5mrS68nLF70be94j4nD+THkYMbwXBgpRVjDEFbM1?=
 =?us-ascii?Q?RH9kfYJutMQ9waHdM9teok8r1bT0jPLr05hOM7Ag7oahod2xQSBliSGH8e5N?=
 =?us-ascii?Q?WVA+LdsZP3I3r6tb5LLfrs8VeCNyzwrOm1NbdDm4d8yGEk8pAwoT8hlmMGhJ?=
 =?us-ascii?Q?T4Ns9z+7ZOKIQFQBAEsenTn2e3yXOo44fYa+ihRC5cucFlstlXPoVtG2j3n8?=
 =?us-ascii?Q?TCvrZTdiLH6fUlWSkIwpFG1CApCm8O5SipWSSiqmuecK7y23wur+SxQ15MQh?=
 =?us-ascii?Q?eRnw+4NyZnN5431hw11sgZGEpp88wm5hNRAxDimjKBC9VTxFORDb5lHLFxZ8?=
 =?us-ascii?Q?XYyaHa2SgF0s2/nrsK/Rir10WqP6+cG734TieD8vHKZGHQWigcFeS7gZyUKO?=
 =?us-ascii?Q?PyCUrDczN7XvUrBA9xK51VRJOZxII+yNfaWsPx57TFgBU+IYPs3/nlWdJUiM?=
 =?us-ascii?Q?wb0DKrUbC49R24rPGQgggW05RHHiQ/6s2d1mFpVFjjUnag0SzZQe6slnqPbn?=
 =?us-ascii?Q?D6vQIoyiW/H8wiKRicUZdG4E4DBn9Bplreeo3QrrSLOvSkxa47uKiLv9NuAX?=
 =?us-ascii?Q?Qz/HzlR27Kch//ZQg1X6ULxdFa2naYUhB8MbpqCuhUoUhh+Hhl5TTmBRwh2V?=
 =?us-ascii?Q?FtQ8ZCBTZySFcWfGdbwAjy4yJfZkaTE8UQe0oJ3x21nlkVB+wt9IjoR86mHn?=
 =?us-ascii?Q?OCXjO10e4C6cwJi8UPkE4WdrJrHWcgbnoRJDLfyeO+Yx0Pg5Le8E0837scJw?=
 =?us-ascii?Q?vW9hoDxgSwNXkSU8LessV6+ew+89s+Fu+T9GwHNiQWxG2fk8S14MVYopibYT?=
 =?us-ascii?Q?ROD2afZEuB2RWKxew4iBdvnwj+ZVWmAeziSusZL/HPgkQIj2/CCyD+8WbeU3?=
 =?us-ascii?Q?xTUH4bnxAN2deD8iGKNuBC8N3EeUnyWByZnsm4eMF65cNbV0RznkiRwsE72m?=
 =?us-ascii?Q?Q3ehM5WjLzG9A923Zf5atTfQIISitJw/fNOiMauAWlmcGz3w2AHd7mdUs6iy?=
 =?us-ascii?Q?eHTJrWTdu+z7atUGzHtn7Fi/1Mk0qrs8T5eVNZcZsFJi5eS4pEcEff578qpG?=
 =?us-ascii?Q?XWtZLFh7rJNgRov+rLptfmfr24csR22lVM52mimbFUlwAw4SSYhZKCWHZsX/?=
 =?us-ascii?Q?qZvdug15WZE6xiAcSrRvlBYeVWwaCWbNMzqfRDm/wSbzZ08PAaDdKCEnCYe9?=
 =?us-ascii?Q?e85nC6Uwug9LQ9dByQwii9UZEWlrO3rUqrSaoDkELWlFNmLLfbSotczyvHGB?=
 =?us-ascii?Q?MypYM4VLjuc3xYHR3f6QYorMPq8+8Jd4Ob1rI89hT+1SkrzsHtsqlcY+Ki6n?=
 =?us-ascii?Q?V2gxKAMiLAQFop2XrmEoPRwayTYl4hKSDd42S1iHoQjTUH4MEif5PokbJHoZ?=
 =?us-ascii?Q?O+v8dI2Yu/I1ZF1TZ07O7UaUc1wnMS/6pPgXCeAkJpKeVraGZvns5i/rOOjy?=
 =?us-ascii?Q?pBLjJl5jRtq2UYhP/+L/GV5nPn4ttzzbJcOhwzIDE+lg1HLgjLEKJ+sCqbK3?=
 =?us-ascii?Q?081ASvDWRA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WwfQQZwNiAPJsLoA6Ohih1BzZsa+efRGyL+dyV46YV148ab/pyg+ZKuX0Q7wCzJoHjvUHP4QnQFZ08dS9CHUPRJ9j4afa3AAmDTU5/NEPHqONQCAmM18STBBY8XQepEpKDUCIoj4JlX09fIqgfj53TrD63eNJkpqvWAygScEWM9xlf3N0wnu+HsQgUQtrddKrIToZ3qEZ/qE74N7f7WKA0ol9bo8wDYqFsOoVQxwls9JenxowMGsrQQ6iPz4Ui9/wnbHLygOr8eZeDI1f5MGEw38p9Yq6IWk4XEPGylIID+mpWFwaDayVQuBUwQCpx/sc9k3zJbDCC/ZSk0yWW690A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8434.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0849a20-0cd6-489d-b52f-08df656337e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 04:21:32.3135 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /7QkhGQyXy5nLHBZaWvj/DUlITbgKQ4ImsaMep0Hy6LZc+p3kVGVtl6k3u8PmX247HqUw95OdOrpxcoTFgsQXlVl2dbq6zgbYFwXCMH/39k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVTPR11MB9887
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Girotra, Himanshu <himanshu.girotra@intel.com>
> Sent: 28 December 2026 21:10
> To: igt-dev@lists.freedesktop.org
> Cc: Gandi, Ramadevi <ramadevi.gandi@intel.com>; Dandamudi, Priyanka
> <priyanka.dandamudi@intel.com>
> Subject: [PATCH i-g-t] tests/intel/xe_prime_self_import: Add basic-dma-bu=
f-
> mmap subtest
>=20
> From: Himanshu Girotra <himanshu.girotra@intel.com>
>=20
> CPU mmap() of an exported dma-buf fd is part of the dma-buf uAPI and is r=
elied
> on by userspace, but no xe test exercises it. The prime_mmap* tests only =
run on
> i915 and kms_mmap_write_crc needs a display, so the path is not covered o=
n xe,
> and not at all on display-less platforms.
Small NIT: the above line is little confusing, can you rephrase it, other t=
han that=20
LGTM,
Reviewed-by: Priyanka Dandamudi <priyanka.dandamudi@intel.com>
>=20
> Add a subtest that exports a read-write dma-buf from a BO, mmap()s the dm=
a-buf
> fd and checks data coherency in both directions against the GEM mmap.
>=20
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
> ---
>  tests/intel/xe_prime_self_import.c | 51 ++++++++++++++++++++++++++++++
>  1 file changed, 51 insertions(+)
>=20
> diff --git a/tests/intel/xe_prime_self_import.c
> b/tests/intel/xe_prime_self_import.c
> index 564930486..0425e4fa0 100644
> --- a/tests/intel/xe_prime_self_import.c
> +++ b/tests/intel/xe_prime_self_import.c
> @@ -515,6 +515,56 @@ static void test_llseek_bad(void)
>  	drm_close_driver(fd);
>  }
>=20
> +/**
> + * SUBTEST: basic-dma-buf-mmap
> + * Description: mmap() a read-write dma-buf exported by xe and check dat=
a is
> + *		coherent in both directions with the GEM mmap
> + */
> +
> +static void test_dma_buf_mmap(void)
> +{
> +	uint32_t handle, *gem_ptr, *dmabuf_ptr;
> +	size_t bo_size, i;
> +	int fd, dma_buf_fd, err;
> +
> +	fd =3D drm_open_driver(DRIVER_XE);
> +
> +	bo_size =3D 4 * xe_get_default_alignment(fd);
> +	handle =3D xe_bo_create(fd, 0, bo_size,
> +			      vram_if_possible(fd, 0),
> +
> DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM);
> +	gem_ptr =3D xe_bo_map(fd, handle, bo_size);
> +	for (i =3D 0; i < bo_size / sizeof(*gem_ptr); i++)
> +		gem_ptr[i] =3D i;
> +
> +	dma_buf_fd =3D prime_handle_to_fd_for_mmap(fd, handle);
> +	igt_assert_f(dma_buf_fd >=3D 0, "dma-buf export with DRM_RDWR failed:
> %s\n",
> +		     strerror(errno));
> +
> +	dmabuf_ptr =3D mmap(NULL, bo_size, PROT_READ | PROT_WRITE,
> MAP_SHARED,
> +			  dma_buf_fd, 0);
> +	err =3D errno;
> +	igt_assert_f(dmabuf_ptr !=3D MAP_FAILED, "dma-buf mmap failed: %s
> (%d)%s\n",
> +		     strerror(err), err,
> +		     err =3D=3D ENOSYS ? " - driver does not implement dma-buf
> mmap" :
> +"");
> +
> +	prime_sync_start(dma_buf_fd, true);
> +	for (i =3D 0; i < bo_size / sizeof(*dmabuf_ptr); i++) {
> +		igt_assert_eq_u32(dmabuf_ptr[i], i);
> +		dmabuf_ptr[i] =3D ~i;
> +	}
> +	prime_sync_end(dma_buf_fd, true);
> +
> +	for (i =3D 0; i < bo_size / sizeof(*gem_ptr); i++)
> +		igt_assert_eq_u32(gem_ptr[i], ~i);
> +
> +	munmap(dmabuf_ptr, bo_size);
> +	munmap(gem_ptr, bo_size);
> +	close(dma_buf_fd);
> +	gem_close(fd, handle);
> +	drm_close_driver(fd);
> +}
> +
>  int igt_main()
>  {
>  	struct {
> @@ -529,6 +579,7 @@ int igt_main()
>  		{ "reimport-vs-gem_close-race", test_reimport_close_race },
>  		{ "basic-llseek-size", test_llseek_size },
>  		{ "basic-llseek-bad", test_llseek_bad },
> +		{ "basic-dma-buf-mmap", test_dma_buf_mmap },
>  	};
>  	int i;
>  	int fd;
> --
> 2.53.0

