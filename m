Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95458606A320
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IVExSZdL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F65B10E560;
	Mon, 30 Nov 2026 09:48:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52EE410E200
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 09:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796032033; x=1827568033;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Zo3uNCEvYJzFAO6gB5Tt4dUF3w/QVAo/9yg7169uApU=;
 b=IVExSZdLFKuIvfReGQVqb9GnZys0yfHYzTTrt4bgQyhEbTFNhfcxxv8S
 CJA6p7bKIDadwtJquaXnoT7wt7jj9ApsGvGKsRo1fimRP3hFUlnjIy+UZ
 NB59J5URiU72BAjJeAX9AB/e/jNOUJIf4Mnn2Bi/E7mscPHcvIjaXAY+6
 Oshz9n3OGUkNShUjk4k4WeyWH8mUvZ82VDs/fJ2mxOvWldNtZQUFbrkSZ
 jaFc+pFOEK7J8v8R9stacAJvPXqHl9kMo6vIfnuE3eJbJBnDYeY9lMIqK
 PxrquMrynVHGeAXN6aJIjQaYfPrcPIfgm5h6UTIeVwcnEm5OiAJ2+RAId g==;
X-CSE-ConnectionGUID: UluiKySjTyK3uTvronMZQw==
X-CSE-MsgGUID: P9iPz8VyQy6aZra7xHO+Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4770468"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4770468"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:47:01 -0800
X-CSE-ConnectionGUID: o/SiHQ5hR/6oWIFlompdTQ==
X-CSE-MsgGUID: feurB0LGSrCLXo0vQ/uPwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13216491"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:46:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:46:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:46:57 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:46:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O98/Ct4UxDwN8YeyTAe3EaR2J/NZTCFuIN6+2hjxnf+TNtOCG55RdIywf1oTM+A7HnZbdtNdNOvPTNuVAKLYHRgk+DKcuji8nX5glJkE3aVKRW86DyWb6T8l6w74WASnwgnwkxeBXFZOX6KJA88wpHxq2D4OmtvFq89qboR2u/Nz7ZfISy6vrXpRvb3KQlnDjAGPTeEkw+Ig3tnUDwMxZMnhGtHAestwWO28GTj2mp8FceMGu1PfouC0mYNPPjJTKG/Xcmwh8blEtUDiuSSksp2XNE7pA60aiYQrQpyL0a5KPBfUkz3Xss/edUIAzdJ1fmgBp7v7ou97Da4AJKqNVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zo3uNCEvYJzFAO6gB5Tt4dUF3w/QVAo/9yg7169uApU=;
 b=pAjV+7Jna7qTfF7NhFZ4Lyt8hRXi/vGlcDqk4bLzZxlgQ7MO9EOGGj2P03t06A61X679E7SA8wEDG8a98vXX1hSmSa+pS1MhJL0Gl7qwLqBpVFB/ejQIeZcICSRofcfLFyGhEAXRHBs5+Cx6pBp/iAdWpdwtEbFCc/HXZK3HNbWm15Q/Y7faDHBYkAHAcrPl97E6LsYgYmtTOwR2N/9yr9oRBTybFwQQjT0tjOExiLwUaO9IxvmLJMU12bk8mdZ3+Si6MrfM83uel2DX6ccZKtR9IgPJ+lqkS3YdsMw0rWDol3MjIr0EeMDp5r3TVjVYaxAWjDrL6qhLzYdLlLEHrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by PH7PR11MB6608.namprd11.prod.outlook.com
 (2603:10b6:510:1b3::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:46:55 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:46:55 +0000
From: "Girotra, Himanshu" <himanshu.girotra@intel.com>
To: "Muppidi, Venkateswara Rao" <venkateswara.rao.muppidi@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "Gandi, Ramadevi" <ramadevi.gandi@intel.com>
Subject: RE: [PATCH i-g-t v2] intel-ci: Update blocklist for CRI core
Thread-Topic: [PATCH i-g-t v2] intel-ci: Update blocklist for CRI core
Thread-Index: AQHdfmpAvmLGcSIN206QRIAI1ei/TrdGYiVA
Date: Mon, 30 Nov 2026 09:46:54 +0000
Message-ID: <AT6PR11MB0728446A133BD0B99AC89254D8984E2@AT6PR11MB072844.namprd11.prod.outlook.com>
References: <20261127122818.5410-1-venkateswara.rao.muppidi@intel.com>
In-Reply-To: <20261127122818.5410-1-venkateswara.rao.muppidi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|PH7PR11MB6608:EE_
x-ms-office365-filtering-correlation-id: 01c37156-1cb4-47f4-dbe3-08df4ec6de4d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: XwOhvoHSOfLORUures+s5C3vjsT/ffb2uXqvil/nIxbZWEmdM2EDXNlTexvcCUemhbmmzRR0jvreij774Xi+6iNOWgMBfhv4gVzo8tBfhMPIGPVKQWQVCXqp4TC56f9rLn4c3MoP9VUURuLaWxZccjCtDly+yWmAPdehen+SSdP+NcGE5+CUfcfVQ9E3pKUNcRCOy+Vafl2f2XlWrEI5BtGNVrpy05MpEFbjwmBez8o3neKkz53DGDuAL1Aci1pEqCsuHeipZpM/67+Ptqk0+kyZbtqyVw6a7przHU+xKXK56gsjS8bCkDAjleVekm20vtfusgH8z2APP/lpRsPmSnsIc7WRwixCtaO03iPABgyyUGM1M6oLZU9dIx7XQUykBuEbtPCRMkLR1YjWVG6IjysSYmkgZqDKaRWbKaqL/tFQYCaQQB0RAY77XFhOMpIV/VvVgjHrml8jP+48jQU5E/Zyy7EJyJBQp+JW9vC91oDnw5a4O8/bQLJsrGl0v9U0FI8naNhuk8IH3zQxKmQ2M7UODfiY0uighRt7XUs+WPEqatUxGMzjdC4mbr5a0jnMhh2KgQrnFX7Nir/OGVWks+NMN0UsQtFFR+zcoKDJt1CKlilMne+Wpq6aB1mIyiTETSD/F52wOlqdG3i9voqYZPH1eAjygjOFLQmApcK0SyvgXWS4zyTd4u9RIEYkwSjMclwhtO9UGEhLM6iz3rmMgyY9ur9pRY1l7zZF3wlE59E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Co0xGBZFeCQ7NRpelGOifULheu3sRrilyXFvk/YLsJnFFahzJ8J5u9b0WZV1?=
 =?us-ascii?Q?ASln0GDm28YamNuPsoZ34x8r4/Vp/dSe6EnTlu3JlGxAxFeEPGrPr3Bvpcox?=
 =?us-ascii?Q?AHnG6avyJmspRp5JXsOk2ryaXGjg1UvDqdC3j2rDijp8R5MQ9Aw1xYg+Zx7N?=
 =?us-ascii?Q?YrypQZZYpeh9KV71UFIS7zzoKc17ZydQM20yG1LWOqI37ZW4wj2ATVQt9w5S?=
 =?us-ascii?Q?LUT69zH2PRVm71/QSkkudugIrWlUD50GanLs023CoHlMHi2cDDyUtYIgvqpa?=
 =?us-ascii?Q?sSWMwBG2LN/LrvJRlEuwat4z+uO+5bJLaOsE+DULsHCIsCpAPy8EQsaMTFkU?=
 =?us-ascii?Q?HAFO3SqFBJAXIFIVYJTcm1D92n3pk/GDZ4n2dF+wr/HUNuFDfQRCUqHIuQyC?=
 =?us-ascii?Q?+AgOK6AppEm6t07x0zxaTQKAZrSiLQHM/ICBLyuXgLmLUNpPID3xCFcmYMf6?=
 =?us-ascii?Q?YkbcPlACnpJGkomnRrQx0nmT9XCyzODbjThZJt4J7SfiMXCUUspMdv2Sw02V?=
 =?us-ascii?Q?QE9ub9C0NM/YxJb87x/DMdTL+eejDVj8NAL1HaIBBw5I/8+/v7pr8zK1Fnju?=
 =?us-ascii?Q?FJiOMk2HRabCuQ8p3L19a8Zx2mw1yEb8cEZOUAsZYZeNgi6wbEr8jNCoep/I?=
 =?us-ascii?Q?H+GdKywn6MG3H0kaWEleUZQNbbFW0Ie7rhCrwp5h9UC4L4jDjyZzwd+uXDCB?=
 =?us-ascii?Q?RTLjEDwaY+OxoIyexuDscLDj5CMgh+i1CMk7xx1t22PF/r7/M1T60hinPUtv?=
 =?us-ascii?Q?tSG5oPf7VRPNQUgw8NVwTGbBxJ0uH3RR+ESU7ynU8Hs8IvpcyLRTz4mTTEg9?=
 =?us-ascii?Q?NX/O49XrgHyDjae3wVlOhc0xCFH5ItVUOn9waZSTQnjtMK0b76keBYKOQSDY?=
 =?us-ascii?Q?wmf03JieE8LxkmwY7sbX1hTPjJUoVaYT/SeMwOME+xeNgG1/diUaHVZf3TQM?=
 =?us-ascii?Q?4hyUN33Lmv46XjMhgGJqa97xNnopBMQYL0kLTtOUNWZ6MKzIUkUxKn6qpOI0?=
 =?us-ascii?Q?0iURAJygUewxn+qrfZAb/Ss4pz13+fZBazAapdg8Lpnfzp8wAXCnvqXvKwa3?=
 =?us-ascii?Q?apXwnyX2/LYWb3/eelqAPgzL6RFZ2MljoYnN6IteFArwg/0650J3zTL9V5hM?=
 =?us-ascii?Q?qHQ49duoGI9024XByBOlwF+TjpHnB85r4NhrSTrOeH3JPE7Z7fTCYLMlRjCV?=
 =?us-ascii?Q?NW+gq0xOzbpKZlZNluSdpFe5juEaiczho+/OKyWBs4tpA9GPG0t5QtGKEuQv?=
 =?us-ascii?Q?ZQZjyqL1/D7awcBj+FpG0rQ420lUBL1QdMDNTUz9hRwgH+0dGtCoBW8brKzN?=
 =?us-ascii?Q?1BvJLS1jpjmnNtSZUyg9nM+LpgWf6p3pnZyOcHA1ii5s99iVC1U/9VfGOGyI?=
 =?us-ascii?Q?EC01eYSmaXLGnwc5cAeVH+r/rxqTVAaZ4hP3+2Rix+lIDu8QxXoFKn1AWvOG?=
 =?us-ascii?Q?YcL5b5SMnYZBrK3ErA50IxrJ7Gjae0UbME6m5Vx7AK+PAvQobpBDk1zIyrwl?=
 =?us-ascii?Q?g0zmj0rql3zAiUJ/12ZA7+TgY4xTafBS0TsN2UjpEy2XT0Q+yu3SNJ/Tgthe?=
 =?us-ascii?Q?WYysmQGdgL/58cvmW3wa7hpbFAPenJLZS+7p+93DAezvUtjhn7x8n4bZwiMB?=
 =?us-ascii?Q?a4+upoAIRY54ezf4pEmLTzf5ekyZoos+hOo4plT1l281AyHuUbDsoH6hiq7m?=
 =?us-ascii?Q?jTp/Lphev1iDiNFGmFej38VPXuWn7DSpRpJwoS2uij9L1jq+PfS2QG3czMdS?=
 =?us-ascii?Q?CafzMAAtaug4epDH8dE96i96UehEddXihMJ+9l8Zx4tWpH4/1hI2oAFebo8E?=
x-ms-exchange-antispam-messagedata-1: Arwj3eKZOJiXMw==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: fpuhYJF5OhqEbM8U3IzkhV2G0/zSHUgI97DGRGpeLwRNEo1h4LjQjtbqIAkyc6iX01q7SExIaqPIPQEEMqYWXrixFZ0m7HJlPknZOeGKHGr40ITDjpVbCHmbJ8BTjNOMXgfO8rxROQ9/mqrp8MqeqRh5qusRxvRkgON8GYAzPB/+kBA8xIPGK3h1WAUByzVJjyZonlE0YKKCZQlYft1RQ8c+K87YelXe1ZfdzIFEsZTX2IWIJ+w3ZvgCAmNU2PYpYy+g9mm54yLeabu4y1/ILJw6WEP6GzKSR/RcCKsmVBH7UUaSzhUrpTvpHeaEqLXWLPSmC/+P+1JH3eSAQGtLRQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01c37156-1cb4-47f4-dbe3-08df4ec6de4d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 09:46:54.9000 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aSfcng/siDLzCtBvtjsTspgtpaIqgY+FagtF8gh5xUh2dnI2FA8E7QH2k8Er9cPo+nolAJwCcy8lZLeSEdNm+EfH6X3HN7865UPgwh1FHWc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6608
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

Hi Venkat,

> -----Original Message-----
> From: Muppidi, Venkateswara Rao <venkateswara.rao.muppidi@intel.com>
> Sent: 27 November 2026 17:58
> To: igt-dev@lists.freedesktop.org
> Cc: Gandi, Ramadevi <ramadevi.gandi@intel.com>; Girotra, Himanshu
> <himanshu.girotra@intel.com>; Muppidi, Venkateswara Rao
> <venkateswara.rao.muppidi@intel.com>
> Subject: [PATCH i-g-t v2] intel-ci: Update blocklist for CRI core
>=20
> Add two more valid skips to the CRI core blocklist:
>=20
> - xe_evict@evict(-beng)?-large-multi-vm(-cm)?: bo_size is 3/8 of VRAM,
>   which exceeds the usable system memory on CRI. The working set size
>   evaluates to zero and the test skips.
> - xe_survivability@runtime-survivability: csc_hw_err debugfs support is
>   not currently required on CRI, so the test is skipped.
>=20
> V2:
> CPU-bind implementation replaced the legacy GPU-bind mechanism on CRI, so
> the test is not applicable.
>=20
> Signed-off-by: Venkateswara Rao Muppidi
> <venkateswara.rao.muppidi@intel.com>
> ---
>  tests/intel-ci/xe.cri.core.blocklist.txt | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>=20
> diff --git a/tests/intel-ci/xe.cri.core.blocklist.txt b/tests/intel-
> ci/xe.cri.core.blocklist.txt
> index 6b77523d6..2a708e50e 100644
> --- a/tests/intel-ci/xe.cri.core.blocklist.txt
> +++ b/tests/intel-ci/xe.cri.core.blocklist.txt
> @@ -76,3 +76,17 @@ igt@xe_mmap@small-bar
> #################################################################
> #
>  igt@xe_vm@single-op-map-mirror-over-bound
>=20
> #################################################################
> #
> +#Valid Skip: bo_size (3/8 of VRAM) exceeds usable system # memory ->
> +ws=3D=3D0 -> skip
> +################################################################
> ##
> +igt@xe_evict@evict(?:-beng)?-large-multi-vm(?:-cm)?
> +################################################################
> ##
> +# Valid Skip: csc_hw_err debugfs support is currently not required
> +################################################################
> ##
> +igt@xe_survivability@runtime-survivability
> +################################################################
> ##

This test is not a valid skip rather obsolete so better to add Obsolete ins=
tead of Valid Skip
> +#Valid Skip: CPU-bind implementation replaced legacy GPU-bind #
> +mechanism
> +################################################################
> ##
> +igt@xe_vm@bind-array-enobufs
> +################################################################
> ##
> --
> 2.43.0

