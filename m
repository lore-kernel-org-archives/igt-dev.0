Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A649606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 11:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=feSb07xM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAB5410E031;
	Fri, 11 Dec 2026 11:37:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A04DB10E860
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796988997; x=1828524997;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=riTjuSJ7FcmsfxgcOz7mwxbpjOpTkV3V8GnbYuQ+xLg=;
 b=feSb07xMFvXyxFTLgPFt9zxIqrY698mK/i2m06hN4X7FcjBRTEbymIVS
 /4mkIwi3TdPKTqZtCRYt5nW7Ym3XK8+52yzRWDgIOHZ/gRHmOdN98JHIH
 ETnmPOG7RqovpckUcXlZ4+vbDafIjzWRojsF8EsoE37vdxzOH19GpGlww
 KPkiVz3KJ057A24UMDl3rwzKwdMJwcYGMawhQXMv5Pf4HPJLLfHPeHY8k
 kAA4nO59nRhA4rY1mcn6QtbbaOMCelr8XKsSAKzeKwQjqm8KGl/iAlXiR
 25CRq5OZAqubmhe5iKHlHStgEs2CnJUQBjrv1FU9sNbe+l2xJNoyQcq8G g==;
X-CSE-ConnectionGUID: ukMbA1XbQDyefDQrISVIMQ==
X-CSE-MsgGUID: HSGl5pQMS2Kii8vff1gsPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5896867"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5896867"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:36:37 -0800
X-CSE-ConnectionGUID: /DEjSKn2Sr+eLZdsQqL49w==
X-CSE-MsgGUID: ghlgeSxzSRWMitRIswXnxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15960929"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 03:36:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 03:36:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 03:36:17 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 03:36:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uqq/m9nFLJCWtXCZWun84sejgPzPkVI6zz7cSrSaJDh9/SS2JvwIu6blS+g2BAzHS60Qvnpwu8luLSOSL2bfLXmDoh3B3kc1m2/0oSY4IOd95mvZVyErUzwlBSsxtLz1pNDhUvEy6Xrm/7nap1fTQnCoB66vFPOgZO78ESQPsSxol4E/z2oe6f4UvmlmZSjM78ttFF4wsxKbfRBt28SNJ362+7Ll5gDQ6Ly7c4g93oxpBXkzIKnnfPHDUQOqFR9EW1Hiz41mHgFJCVTZzrAyNOrcpu9tX6J9YPjo6E5FE8te9oKliTwoKJbjFCRBQjmt202jdur5WswRE29b1XYhsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=riTjuSJ7FcmsfxgcOz7mwxbpjOpTkV3V8GnbYuQ+xLg=;
 b=AO2yeherOS+uRzttZFw4KzuTNEdYONC2f3WFa2vuif/mczcwVZKzFH2/TqkfGWIyPutLq3cnNXwn3VSRbu/U5dL0ZBrtSd8WXoa1YiS6WfsFNMiVQJu8JfhnApcS8q36rVMXq8j8n4/OXC+sEHSpq0Z+mcG+ZxbZU9GYFFD5fUxgTeAxZtvD8QZOfH4L16AsUd4hsGM88HwvAAFtLwz/TBWsrmBnFNzVPCa5zwmjXsaIJCOLUsIL9SoPEPrvfbX+ahJJ9SODt0RAElnyaAR6I8YHfY41g31FQ8zuHajiIUc7Eh0bB1uB20dRZUVlaE52yvF+dI9119NM0sL0WiPirA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BN9PR11MB5273.namprd11.prod.outlook.com (2603:10b6:408:132::8)
 by MN2PR11MB4565.namprd11.prod.outlook.com (2603:10b6:208:26a::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 11:36:09 +0000
Received: from BN9PR11MB5273.namprd11.prod.outlook.com
 ([fe80::cd29:11b3:288a:2794]) by BN9PR11MB5273.namprd11.prod.outlook.com
 ([fe80::cd29:11b3:288a:2794%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 11:36:09 +0000
From: "Chauhan, Aditya" <aditya.chauhan@intel.com>
To: Kolanupaka Naveena <kolanupaka.naveena@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, "Kolanupaka
 Naveena" <kolanupaka.naveena@intel.com>
Subject: RE: [PATCH i-g-t] intel-ci: Block xe_compute@eu-busy-10s test
Thread-Topic: [PATCH i-g-t] intel-ci: Block xe_compute@eu-busy-10s test
Thread-Index: AQHdiTjU1wJ6WUFrWEGVbTIuYshjlbdXtFcw
Date: Fri, 11 Dec 2026 11:36:09 +0000
Message-ID: <BN9PR11MB5273F22E6D9819EC7EB6743F99532@BN9PR11MB5273.namprd11.prod.outlook.com>
References: <20261211062642.3491093-1-kolanupaka.naveena@intel.com>
In-Reply-To: <20261211062642.3491093-1-kolanupaka.naveena@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR11MB5273:EE_|MN2PR11MB4565:EE_
x-ms-office365-filtering-correlation-id: ff076718-15c3-436c-6512-08df577af3a2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: dB1Ar0J5Y5+//SJ2UYhiUTteDxHWYr1OVQDRJhBAlDxYHZJqUPLiVeji+fkciI05C4HBGOVHREM7hrJ5bUfJnt8F5a0l7PpjYi10Mg7teKU2tLBmXlBMT5GO8y6wxPexuuYVR6pYOTiCh/JKjB3DKCXtHdYGTDKsI5JyYe4qyO/7pTRBkIOgx56xA6OS4QEcA6yrfQx8sGU8AvzEMhltm3R9Rf32vit4vDOXTGEE4NtE5wXwcgDiH/s5j+o13Hx2nFUKaYsmh+XegsWsXZNMPPhKa9NS28DAsk745sV4D5gDZL1iD8m1fqD+6fngqfH8KFrBrx6UhaRtPunZG5tZYbHBjFZeoS4OLGFOaY1aYvs/X1vtXciTeQwXiyh68WVQPnLeJton7js++9VKmgx2OVIQQgYYV+Mw3Ty6xGvZISD6dSmfF/9cuRgM1IOhQn75ximB3J5313eAC9C58/fVWLwPLXbpzFQdyzQhX83QGHXjb5H/Tzb3Uy8RFQ5d6rIxQ0ShaBwSzBJZHXJXp6C0qUUilyXO16LUfHBSqjc+6C3ajGIL0WBiHkNYeoiFKeG4ldKi4wCqndL3MTMLGSeFhQ09zbuCoMaXkdz30onc/VBKboSyQgXsN9d+2te9V6fmNSLQFYfDHVa2F7NFYo1kMhq/Y8qvI0oXEXA8128nJfl2ybXMdgK08DKDMYsY2ZkdEMUSYES21MWU2aBiHAX4GX4Z3haml43guq2qZH1hxwk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9PR11MB5273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?cNUw6EVg1jEUBxpuAlCZsnZkuiSzQQ7Nt+4Gvl6Vr4c0GpojUPCtyU4O+g9j?=
 =?us-ascii?Q?9r7tMlhZkC5B9ydnZ9YN7XW0A67Cg/HiHAImSJGdvnK7r+bvL2+3sTt/IAkk?=
 =?us-ascii?Q?+ygX3UT9ygyqCfdjnoA2kZoHZ6XF1/Ane+933NH/+DLqyZRplU7h6kPb/09F?=
 =?us-ascii?Q?VZQcJDNj7FVimS029oZ1JMbXhkV6HqB1wKkl8vxKfSW3Dn+fxsoOfkq/MSis?=
 =?us-ascii?Q?GevUnNujpEiO0EcYuE6t+tyAnlgK9lfq5dcm3/ElNk/FGjqj8tknOL/U9+ok?=
 =?us-ascii?Q?vt5ZVZisN7Xi4Nxj3NyVhFo8dhffPPsOaXqIC3T4fZGkxVcg0Vscc5jNKUOF?=
 =?us-ascii?Q?eFkBZSegTyYfiojZMZ/D9cryx7wLRDB5XBrKPLXk2Flc29u5XSCyje7GRg3l?=
 =?us-ascii?Q?0sSXO9vcQnii3vFPwcsVcbPk/aYVATy7yEs3A5/BJxRomVfyHQkUT64xJTIf?=
 =?us-ascii?Q?KTlB6WB4o1YnPTaPYtx5OQ3mhu/4qvpjOlrLlSnn1tY2erIFDWV6eiArnZI7?=
 =?us-ascii?Q?D1vurEtOfTdQxwEkr37CCV/oy+fC6BS7b4eutWmEzBW4R7VXOzM5nOPBw/7Q?=
 =?us-ascii?Q?uX8RTzGlWC9/VChxhYp/YQ/c7g9aF53ZEpXPx/xlIfxbz5tCKAS1/UwLpoB2?=
 =?us-ascii?Q?pftwtL8m3LXEn0xEN9h4ENgqx5xpAKbU7/PPQZknCEhyboN8VLx1cXOUmgHk?=
 =?us-ascii?Q?D667ThOaq0n+++kAn7wQaqGK4u2CTeY7xnLo3IXHTzimO6YNCPAH5yQLtfLN?=
 =?us-ascii?Q?c+bq2Rr8YffbG72Rl/AfAMR9SsFDwp/cWFOyZMgbiIdiVgzEEeJ5lJEIIF95?=
 =?us-ascii?Q?rOo6DYGFZrYEfuw/5cseEYksI3QVzg5g4aZvb5dcXF2Xu7QxBXrMfIIA5zEP?=
 =?us-ascii?Q?XA1GoRRveKIqI/C6ysdWOZZ1WTGmzL3aoBxgUWEe6xN1Pp3iAKYhksDhFI8l?=
 =?us-ascii?Q?Cw0A9GN1uZJSS4e6pI2GO8TqKsI6Z23j7ZrVre0K2+bwUskgVIOC/BT/sHqw?=
 =?us-ascii?Q?Z/H2ABkKmgcfFJ041oiA+ZuyjEPmKptxx1EXU1X9Hf2y/AHw40uEU6Is36qs?=
 =?us-ascii?Q?+KZ8Muqj0FCnlCVvweLNH1AhVs7Uk0aO9xaC9ku6t6aRfBfjd/pwDmJW3qV4?=
 =?us-ascii?Q?71yWMRW20QkWtTNLNg7hswLggynx8BMvVedqc7UiUmX3tZOC/zf4PYH82HE6?=
 =?us-ascii?Q?m9JTYQxhX9nfE+1kTnawn91qUdDrje+A7TFD161J6XS/OvXE5/lNzMA5tUy9?=
 =?us-ascii?Q?7plCNpfsTmGfpK+Bu5n5QvgdvKWjA6h4ZJHEi9wcPY6fAMqWnFw6345fpP85?=
 =?us-ascii?Q?nsts1jogelNN6HS0aZaWBwvvgCr5EYUlyGc+cAFgNYynttgLqAhypQJS6CgC?=
 =?us-ascii?Q?2i/u9FVufa2rj9eGHP8QBw+gRg+i8UC8aM7l2g4SuGz/c6hsNw563VdWBlIT?=
 =?us-ascii?Q?H8q2LOYZPQ+l2mN/c42Tsx5tu9PLXHdGYg+hLTG3poD0eHTmEf42IX5W0z3v?=
 =?us-ascii?Q?LjJIf+LKLNBh9J7lJQOhGD5Vqnrfq/PSXstJEngZPJscjWiD4ntee17DnSH3?=
 =?us-ascii?Q?DDRpl/d0qpkRDgvQ4tqdRZs8rqHBYB9P7YGckYo+NKcHZqBlstvOMyCmL6Gm?=
 =?us-ascii?Q?KshhvgZ8w9KQiSXFc3rB2chjcaQsPwV2VyrsNENfvBmM7MMybMsLORx9ZNHy?=
 =?us-ascii?Q?BZAFdCa9Om2wsGPhJJC/t0ExgS1pFRODQzBC54eRW/NQq1Vlsn07DBvClXfQ?=
 =?us-ascii?Q?qgWi1wD80g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FgmQNnlJmF239kzALPii9n9ep1ZJj4D9neY/s1gC/IEPNb+5X5g8Bf17fVbJW9OwB570JY++rFweDn53/CrD8aI0dwdXzuwrZYR9NTrt5L6UHW3JeKCAOR09buZCLrsx5DJf7RxINLFkMmjg81PB4d4kGfl6jJhD3bZoL6XqAEkYLKBSZIAg12Hku8cF3VXcTwT2iN8Lkg5bBiQOyQTl/Wi/ghWwm0haUrDuqcssH6q6Rq9Uat5RwMVhjkIRYm3mOskWcGnAWO/RDtjLjblGKfJTHPg3B/drzYuZB2GQocoUR2cLoD5ciKhr4bRf0wSJE8eIsjdfD9lL6fLXhRHdkQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR11MB5273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff076718-15c3-436c-6512-08df577af3a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 11:36:09.4670 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oqfsslCXo7NaLB12Hbs65/4EYV2iLn84TpOUnOe7rZleceqizlI4OIDNnPjiHc1TzxyaDMiTDHXI5b6hNqmyh0s91FAn7dpOMKMl1cFiX2M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4565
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Aditya Chauhan <aditya.chauhan@intel.com>

> -----Original Message-----
> From: igt-dev <igt-dev-bounces@lists.freedesktop.org> On Behalf Of
> kolanupaka.naveena@intel.com
> Sent: 11 December 2026 11:57
> To: igt-dev@lists.freedesktop.org; Kolanupaka Naveena
> <kolanupaka.naveena@intel.com>
> Subject: [PATCH i-g-t] intel-ci: Block xe_compute@eu-busy-10s test
>=20
> From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
>=20
> xe_compute@eu-busy-10s test expected to be skipped on PTL as it requires
> multiple CCS engines. Hence adding it to blocklist.
>=20
> Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
> ---
>  tests/intel-ci/xe.ptl.core.blocklist.txt | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/tests/intel-ci/xe.ptl.core.blocklist.txt b/tests/intel-
> ci/xe.ptl.core.blocklist.txt
> index 30978ad60..16af3415a 100644
> --- a/tests/intel-ci/xe.ptl.core.blocklist.txt
> +++ b/tests/intel-ci/xe.ptl.core.blocklist.txt
> @@ -64,6 +64,7 @@ igt@xe_pm@d3hot-i2c
>=20
> #################################################################
> #
>  igt@xe_compute@ccs-mode-basic
>  igt@xe_compute@ccs-mode-compute-kernel
> +igt@xe_compute@eu-busy-10s
>=20
> #################################################################
>  # Expected skips as the tests are not supported on PTL
> #################################################################
> #
> --
> 2.43.0

