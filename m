Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AFC606A33B
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNRuVfoQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BCA510EE5E;
	Mon, 30 Nov 2026 10:21:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13C0210EE5E
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 10:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796034021; x=1827570021;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Fm5+X8poI9YRlqJXU1ObkppcxQb92k593nwg2hdpa2g=;
 b=UNRuVfoQAibqTGMbE90cTfQ53JJZTROjLfppAatmHZ2xIxOb5kavGqi5
 aGRDvsAHMy3Y1Qnig59rnAaq0IuoNXGv3aoD2leJCHWolzZWwRnrOOEoO
 yBMMUJ/pmdtH5117qygufP2C0m2S3FWKuewPGPtMYTaCfDgqdLj4Lm01F
 B77h294wBUUqhoIKAveo+0uN710pUBfnXMYCztFgCbDyJUkb4AVgcHvMK
 YEjd7yUymjhxnrmDAwH9x44mbT6ZtHw0cqhGEuUidTUFekPNB0yVDblCC
 z6WDSe9IaBMBHaAPY+sDFyDuf6aHLmqnSAdbskiS6b0QzrQlVqxE90HXA g==;
X-CSE-ConnectionGUID: YTQiVMXOSZWGOPLWYmjL7Q==
X-CSE-MsgGUID: tojP/JKbQce4T/oa3jahwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4879540"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4879540"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:20:20 -0800
X-CSE-ConnectionGUID: T4DBJAawTb+cp1dPK0LeNw==
X-CSE-MsgGUID: fr0/OsCqQTuVK+uZuw4RMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13500151"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:20:20 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:20:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 02:20:19 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.14) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:20:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gl4BtOyA4lPE9g5EeBZcJs7dcqdMINuYww6PCBdipuVz33BGtxAtidE6D7fItf8KIwu6iuQMGoEDrj+9a+O5io0//qhqzpF4Q8tZqcKonppmozE/FuNdIY26rwXigyrDeeNTiHYEGi8buI8xIhMhnSmAxvIp/UtaE16nORaYcjnrJGvUt3PF2Xlpa0qWvheRnbAy6O+qfvnowM/BYniAJ7mTP2E6f2Dy8mBiVjS5H5gnqYjXVeRjCiR5y/c2LAYgjFxf5P0Gg8uoPZHu5Gcr5Bd0S2MHMKe1zxn00HffsXPfIo53rxk88XsgJVoADofHRGEdookYbZJuH6DFBebHig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fm5+X8poI9YRlqJXU1ObkppcxQb92k593nwg2hdpa2g=;
 b=kNVy+XJt31izfv6bJhIhpCeuIaN0C1At9CaVmND/Hn91Ax7mH2AwIC/ieBoMs7ADbx2v8TeoVIa/apQplsMVLRbmQ30oCcFK8J4CsppyeKbejK9/+zP4xhyWC2RYveCIh9Lfe0zeci62raYRkDY7PKzEkv+3hFuenpBPqrDK82NXNeBObZsHtm60eh8kFjwaUHpmp0iOus+CrId3YJlIzjS5493WFX5wSQm52mEDmDFs/cSAzfOMIfa1fHXzF4s3CM2q4+MAB5uFPZBjS63jWul8j05z02Geqm9ARG9/gUi2afxttDrM69v+egXBWB4FarOg99h0fwpX2jyNEogzNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by SA2PR11MB4969.namprd11.prod.outlook.com
 (2603:10b6:806:111::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:20:07 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 10:20:07 +0000
From: "Girotra, Himanshu" <himanshu.girotra@intel.com>
To: "Muppidi, Venkateswara Rao" <venkateswara.rao.muppidi@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "Gandi, Ramadevi" <ramadevi.gandi@intel.com>
Subject: RE: [PATCH i-g-t v3] intel-ci: Update blocklist for CRI core
Thread-Topic: [PATCH i-g-t v3] intel-ci: Update blocklist for CRI core
Thread-Index: AQHdgLQJ8zyxzJ6ZIk26RW+cfahjrbdGZ0kw
Date: Mon, 30 Nov 2026 10:20:06 +0000
Message-ID: <AT6PR11MB0728447FB2BA79C9C6D553D6F9984E2@AT6PR11MB072844.namprd11.prod.outlook.com>
References: <20261130102126.25574-1-venkateswara.rao.muppidi@intel.com>
In-Reply-To: <20261130102126.25574-1-venkateswara.rao.muppidi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|SA2PR11MB4969:EE_
x-ms-office365-filtering-correlation-id: 7d9f4284-de25-4279-eae8-08df4ecb819d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|38070700021|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
x-microsoft-antispam-message-info: N+ZYda60lwZLc4ZowdqKpUNW5FepbZz+Tddk+87enKV2PakIIEUnqq2xCV5P7Z2BaR/qVEGhxbbhkgDEJsMCLLzzh2WeEIb/4HDE3euWYDNrJxl1OGP9Pi1EXdlR12+N9C0NCMhz0AvjSI16Z1ePwTdk51FQlR/cHvSAvW3YfIWnOrmcyvvcf6fq5ppaBGbbDQiX1WYwxUUnk/o1OFNMpLPusm/0EqL9L/SABjkDfB6lCUr8huumT6Og77LlC4/cmAfvBid/xp/rlL+TfkhCDgFxoz0U0hc/B7h4ZzQpv0uQqvexrhescCehVDnhzLWEsKyN7hRRhVpjUvlSQsHmvD/jugtaqtufpboCRi+YOj1WX5i/JVUQfEMoAxo2Oxm7qrEiQbDSlXtLEAc556K3rD2Ost2XOhxNLeGTv1DyfvkEZ3NfXu4QnEkkK+E/IwSNq8ijNFxjJYfZbZkX00M2E7+xRH2Ka7HNajYk/ifHhgnyiDok/mzSmP0bqGTMzbZwJMuTrl4GZfhaMW5aLoPA58Iz5he3NOTO4yKpVAHMTYSrQBbPfE+mHIRUovMtDeirMXoEDkGE2VnWBqSnLBUNuxLaKBSuJQmo01C0KrqK+/TFFeEYB23PJ9M8wJ2evmYXljwmwXuTlMOFu0EwEzgEEnlKgdS4do0+Gh/A1lGzKhjSZVavnpDpfeqnQuvPhMmWKxHtZ1qESeSQcRuv+6sqOT0YYjXm0uXOxVf6RoUAGdo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(38070700021)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?nZ5bIv3xZ3vDa/gSojd3upzLNBZ46LoEGikEEvIlVOB2B812f7fyvPyGsJza?=
 =?us-ascii?Q?wEHpId+bga9GamwXP2gupuQeFjk+YWhaNWCwcccprI0iDLYk3EsTO+YHs+uF?=
 =?us-ascii?Q?GHtQo5ksR//woKlgGmKqKnri3Wo1ekEYVtP/FQvH68y5kRfOBuLJGAA1EOSR?=
 =?us-ascii?Q?UK0xLrQ44WHiXBK3n4rU1+Hc+Qrw0tl+KuRIPBfs2dGcBOHuZf9UMIlzf+dD?=
 =?us-ascii?Q?zjZrvGQL83AKDOm92oUtoILdtGp1x7wCf5xODKs8W+RIIiWrU6YGjh3Q7W2j?=
 =?us-ascii?Q?uJLRks8sOJX3+txx2wkNhpzZ1mrm0iG5B9ZA4USVfvnJlpPDz458qs24MgRn?=
 =?us-ascii?Q?JCSDD0PL4u3Wh9ScdECu5yflfjjxG4xP5DOOUDwfc0yRRM17LkuD/5+ClmSU?=
 =?us-ascii?Q?FRV4AyMT2AFs59Du3Q/mGvDPqto4MJ4qokfOezv2y+E2Oj7iTiDkqUqCffiR?=
 =?us-ascii?Q?EvMBlDxQZF5ZDwy/jl41sN2zKtQvwKuWMKiMmKMRgSrRTlkJpIaRxfAfOCcv?=
 =?us-ascii?Q?PUgR4x9hXxnW/hR0pumPHIYw5GtamDziD2+UbahsaXDWn/4cL6jKSNubwJFb?=
 =?us-ascii?Q?czzcTM1EOuBV0/adNQ/YF0FT06X23hTVLfLF6eew1QkXO4XpQ/uLtfhg8CoY?=
 =?us-ascii?Q?EKwmy3F+hOXCzW1ZT4d4J6YZka5Y+u1USLAeCszqXbRe+lwv2rUxdB1cDuM6?=
 =?us-ascii?Q?vMEIzi4MiTvaebX36ji/SEP4PsoI1DsoNp9cqH2K8S1RKMiLk+wiqBcmmwTt?=
 =?us-ascii?Q?cVaRyKNRAnBjnZKpm+u+1fcVa4si5K/uZl8DWIqdKJb2alYswFqO3X9N6LQj?=
 =?us-ascii?Q?ysswi+z0XOaJ8mexNv0AFfjofqRnn5RAdZHZ91BfmLpmYZhEqRwYxNyKEMPa?=
 =?us-ascii?Q?ZwArT9UPPuzVpcqvrCodsVbtXq3VJXWjqdP5FL913tz9oX3bmfJTs8OovsGD?=
 =?us-ascii?Q?BsWGlz3FxWWX1s9brk0X7jCXayfsKOayt0Qa7o1TNM4pTyctu+ozasMsKolj?=
 =?us-ascii?Q?ueQUiFWJCasX9ZRfjf8ozRLqBzSnFNUlpAB0ctLgMqNb5tT8WJMPCdDkLu8O?=
 =?us-ascii?Q?oYmMqGlVxtYc27CYBzZLb2SyF1h+EuuAcHzzj1myJVbQFtmdEocZ1kAeo6BI?=
 =?us-ascii?Q?JkXm8F+tKOnfMtQ9MyrMjMB8MhcXVmcvF6NZVTsfyZQDDhyTW4gB87h1NZdA?=
 =?us-ascii?Q?wF2Q0iv48kWk84WWl5wVEHfDHC0eOaakyQjPeL4SwzZbj2Fw4VCl6Ux1Lwl9?=
 =?us-ascii?Q?TtMLpqvQOpeRFGAW++F6CjE0hYf/szEf/hX2b+LlHJjw/fQVnhbWEh1vXKJa?=
 =?us-ascii?Q?Frxyz6XdLnaXYr3u9GtFKALcZP2u53/cGCFVUv36a0K2m3WOhhr+pCd1s+HQ?=
 =?us-ascii?Q?s/M9Hk0G7PT/tSFFUC0xEjQLmtAFeVsKAZ2C4e/nTwygNGyLxYu7qvOv4UbK?=
 =?us-ascii?Q?GTf9uSgmfQI6i9LzN1wRcT9BQaq2u9rXdP+faxtuqLK9wrz0KfwKw6CsRuoZ?=
 =?us-ascii?Q?PaKqzHO7dnsb/0QCJ9uhIj394af97TZbd3kJlOplZNe+5Z3hfNnn6e1OEnxO?=
 =?us-ascii?Q?i0Eqe1AIj11w7hT/OEuQ+FFl7vgj9j9128I9RHCj7RtLM0nUo8AyT97GEMll?=
 =?us-ascii?Q?3NckhnMEcQ9GdydXQeyRa0bG266oRELEzpxjwvx2gy9Bl90qKLQj9zqjE8e2?=
 =?us-ascii?Q?3GfsRL/b9i0YJunO6kFZegSn2AXdYIBAJ6Zq76VnKq160ba70RvBjNgkSPQ6?=
 =?us-ascii?Q?QspAE7O8FolV6gGS+Evw96pnTSAUzB6IrYkUHhH3UWe8eyCG3QBIVA3Aa2Be?=
x-ms-exchange-antispam-messagedata-1: eXLK102kg5GQRg==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: aE1bFayDZDFHcbp8Vj+9TbFroiqj0WYFSeMu6b8zs2LOp01C7SG+YJsCcTUmrghZaicseGlJ5McS2yQixVImKQcWbk3OuwFKp0Chwn5GHPk0pDj5w9cI3dHxx4eYQYLA57nt+ok9EahngV6wnwcxSiagBh9kBFsEnwKC17zFpRrgczoPSVja9veHhpHQCpqXhZ2aZVQR5Zl5oCUSLolBON8HYvHBAxfpzaaNMWVuVmF/tkPwReBq5SEuK9t0hfRzjkxj6VSgJak9GokSMcllzLbrLLFalKO5iqYnYMYmcLnQ29A2Rbhr1TANet4qcZJk1N5Qe0EKSy+JGBG7CS2Ifg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d9f4284-de25-4279-eae8-08df4ecb819d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 10:20:06.9499 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OZbh7a/36vvmj4+SbINHDnbEQc4oJxgKaNJHyZJJ/kWsVtQa9pHR36HFsAgSx8ij4g0f3EqZmnGJZC4eePvMW2h/Tv5cUn3aMcAx8zzo0ak=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4969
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
> From: Muppidi, Venkateswara Rao <venkateswara.rao.muppidi@intel.com>
> Sent: 30 November 2026 15:51
> To: igt-dev@lists.freedesktop.org
> Cc: Gandi, Ramadevi <ramadevi.gandi@intel.com>; Girotra, Himanshu
> <himanshu.girotra@intel.com>; Muppidi, Venkateswara Rao
> <venkateswara.rao.muppidi@intel.com>
> Subject: [PATCH i-g-t v3] intel-ci: Update blocklist for CRI core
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
> v3:
> - changed Valid skip to obsolete. (Himanshu)

Reviewed-by: Himanshu Girotra <himanshu.girotra@intel.com>
>=20
> Signed-off-by: Venkateswara Rao Muppidi
> <venkateswara.rao.muppidi@intel.com>
> ---
>  tests/intel-ci/xe.cri.core.blocklist.txt | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>=20
> diff --git a/tests/intel-ci/xe.cri.core.blocklist.txt b/tests/intel-
> ci/xe.cri.core.blocklist.txt
> index 6b77523d6..5b295cb2f 100644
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
> +#Obsolete: CPU-bind implementation replaced legacy GPU-bind # mechanism
> +################################################################
> ##
> +igt@xe_vm@bind-array-enobufs
> +################################################################
> ##
> --
> 2.43.0

