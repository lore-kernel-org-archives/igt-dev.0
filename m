Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA86606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 10:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C3yESvPr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D43B110E4C3;
	Wed,  9 Dec 2026 10:08:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7E8510E4C3
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 10:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796810834; x=1828346834;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=XE0dfa0Z4uaAmf9kZnOkrxBMN9lDqB5C7CkW7NUsvVA=;
 b=C3yESvPrfFinDtPJu9aAm+CaYaHGcpddQfjVGNNFby79uvJypSZDoxFW
 lpO0Rt7fYS2xduSxdrSgFXbQUQpxU6+ilC6WTUSsZoqvpbsRll/SkZ/u/
 MCK4E1gHbsNuHQmy1vwZQXRFArd3IIwIRFGWSH10gWaheFt13s9ZjZkX9
 U9fYqgMZH/os57muyKvXax77L0Aif7yBoz4gUH8tP17Ox0mT+t0KE9TSG
 I+Gxr/hE+7RNZEvDyo3WA+Qww74AjYLRqmpVMlsxJR6YeifyyVIqU5d6t
 EUlPy4eL+/k1yNreYzrHfjttNirq/Y0aCP6C4UFo+2VAkcJzEZrvaN9H/ g==;
X-CSE-ConnectionGUID: 7EmtmZiiQJaR+PzR5fCqZA==
X-CSE-MsgGUID: xqrB3SSkSJ2PqmRCKDUepA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5692388"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5692388"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:07:13 -0800
X-CSE-ConnectionGUID: IGCjRN8ETKabxp9+J0xH7g==
X-CSE-MsgGUID: CZG7ipwpS8WzuoARB1l6ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15257353"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:07:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:07:13 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 02:07:13 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 02:07:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NF0upXJ7fx/DlCL5ggu5+/otbgBDII+5rLptJfXwFE8PGWqVaxTWn43eaykgA0pa4M8tX4wzvAkBYYjXoVT3JusoQcxXgHzalfBeg1D7J+i8GNFNrA7wUdTeEQI97J8lX3/S+oTF0bvhY4/y22t+OKBRGcE2oiMDnKOTA54gyqL9nYE/4c7lWjxgWNETCEXvopoeKx2Z4LihyHEG7sMbmmKlqh9ScAzKBlBt6yefdpeadU0oVXsfG4+oNpMLPcxL02ObFkGtxcfIkNDwJkTjyxB4dTn8Mun6XTPRpST7Uc+W+8E0emxcCMjXY9yC/ktjOutoOhf0O/U0v0bvZAJdsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XE0dfa0Z4uaAmf9kZnOkrxBMN9lDqB5C7CkW7NUsvVA=;
 b=g0hrD44xUKPmEJBNg0Tgui1LtcTL4m+r1wOTLrT+gDvPRFoz3habMhX/jWy06rhmTeZKXatZwMk+5CMfjZnBTZFuqlgrD47i2ooBke2CAWBNjZ6Z4fUiOfQNYD7y9cwClzNC1G3aAW0sTMGGc8XgEuzcHnNv6pbrErMN5gEuZ1Ru0mAsHP7QD5invM8wdBYsIqidCtzOhwyIfWzYqRu7YHenxEjgB0KeRA2Jer9HBhauF1LvJlinPMSa+Y1b/mYI5N/4ftWqmQJlqYs2rwJ+M9elU5LLpJ0migtCMBuwZS3ESvCwydqo6C6K+bPjEV13DwdfkC9ayh4fM7QOrzdGhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by DS6PR11MB425752.namprd11.prod.outlook.com
 (2603:10b6:8:528::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 10:07:11 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:07:11 +0000
Date: Wed, 9 Dec 2026 10:07:01 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 02/12] tools/gputop/xe_gputop: fix error
 handling, clean_up index and leaks
Message-ID: <gvxi2sfuz6ugojjcjrothjytq5xt3mbaanffbcvi2o5zea5olg@jmkjlkzdn4pv>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <cc45041a9f8fc7623c4e378fb6be8822d0f787a5.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <cc45041a9f8fc7623c4e378fb6be8822d0f787a5.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0029.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::18) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|DS6PR11MB425752:EE_
X-MS-Office365-Filtering-Correlation-Id: 898ea243-341f-470d-3d39-08df55dc309b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026140227099003|261021123027099003|261009223027099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|22082099003|18002099003|11063799006|4143699003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: KHvdsQAVpkUfRXgCeSlcRai/Wvrl2f3XJpoEnTvfuQWxA6ZUOyGerX1QztdECsekKs4DrvsC2/hkirWbRKH9Vt4R3QTBRphaGbtPeGI8INvNHzILGw6rqC4l/ftXLVe+MKsoVDwVzROLlO7AEqj64A0yMpEszj+8S0qbEJip3YGF89LMFuY6P7lsbw/7NPSy2u/XlY94ibGRQJcCsgFfDHt/ZILXZpM8rgJ5Z/LbSXKwOyrWA9v7j8eiAd8LcXj+n+mwklp8ite9Yb7b+Z0kZm7D/lzJpSh0t/HftNWNEYCXboWUE7eUecvLF3IqHI6Wp+/UUmYi1Rqda4ustm5L/5lhAijvHSdJHAerAfyGjJiz07gSSkuZ4IYdOA6lbEYUlxBTFq12iYVy/I2sfCWwLApoLJsNJa6onBiOKfKAbIZBqHheehif2XDNBzgC4QST3zfMOYck65icOG2YRGLLYWbKZBPcA4e8//2RQBQLm/yttn/Nkpx6NMj42nCOEYP+YatRAPvCgZt2DftC0npmG7H9ImHQ4BbZribfb71GA+MvK2OBmk/5TjsFqbtSNqRpGghsp0wZCsam6lwYAZ935BRYdnGrlJpSNBwW2XKRZ2c90GID3QyVBmm1wbM20QRPs/G5pxAIZZfbypfIorb6RhFOMy3OAaUQQSZoJ/f2nmQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(22082099003)(18002099003)(11063799006)(4143699003)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXpMblJ5ZUtzaXQvcC9hMXFaT3RqdnVNUzlnNjMzUWN5R0szZ3pVUlc2RFJu?=
 =?utf-8?B?eHVwWXV3MU8vdWROZjgrTnZmRlRLUWx0UERCekRxb1g1M1RTMnQxVkNkWmUv?=
 =?utf-8?B?U0dCWjIrUFJhaVMyWkV3UTdWL2ZPSUZLVmJ5Sjd3MVhuU3pCN0xVNkRXdVJq?=
 =?utf-8?B?Q04vaGdUV0tLVUE0MFZxcGpTbFBLSS84bzJ0SW5ISHFGcVJzSURXWHFxcXd2?=
 =?utf-8?B?NzVHUUhBeEUwczh5WFhWb29oZmptZTJCeGdzSTNuajZ5MjBuczRsclA3MUpB?=
 =?utf-8?B?OENJMG9ZNEU1bmhzcHJITWpYMlpFSS9yUzEyRWZpcUlmZTE3RVVta1ZYYnpv?=
 =?utf-8?B?cGRpM0RBTlYvak5LeE9tU0dlOVJ1cy9EVGVJWXByNlM2NDk1NFFjdHhpTEtC?=
 =?utf-8?B?cTZMLzgxWmZrME8vR2FKRlFtNzZLdFhHdysrVWs3REw3Sy9QSkhXRnhNWTBD?=
 =?utf-8?B?MHN0aVcyL2VFcFFBR2dXcStZV0F2NjZWdmErdldYVkg2eFBQUktzQ2x6MlFh?=
 =?utf-8?B?bmxHZUMzZDltSVhva05SNHZEVytyZU02Skh4c2dBdkU2L3liRDRnQ1c3Y2RN?=
 =?utf-8?B?bnpHbHJuNGpKOTRRMDB4ZlM0bFJmYURKRi9GN3o3RVlxbElNaGtVMG9ESks4?=
 =?utf-8?B?NEZscFpleHBESUh6SUNPY3NkbXcyeEtodWtsTmhaejNqSDhqcExkaUdHZ3ZH?=
 =?utf-8?B?b0xLeXU0MzVPY29yaWtEWCs2bG5YQ0lmSENsaDhJbUxJdVh4TFZubnhTc1By?=
 =?utf-8?B?YVRMUDBRYy83MFRITzFkVmVVNG1RZDNzTUhjNVNzaTdnNGtIbVRwaGhicjYz?=
 =?utf-8?B?eWhlNDZBNDEvb2VJQk5TVUhueHJQMlVoU3gvdk1KUWlDTWs3azFuZS9YNHMr?=
 =?utf-8?B?OXFLQ2huL1RGa2xTRlM3RzBTRWs1U0FaaVJBZFFIbFZsSXFCWlNjdytlY3I4?=
 =?utf-8?B?QjlVblNYYkxVRm9aVFJKZEtVQm9LRE4yanNyaXRtSHV4QUUvZW9DRjArRkNH?=
 =?utf-8?B?ZEp3TFNTN2pWckNLcG8yUVhsLzlNNDd3bHp4amNlQVNNdDllTFNFS1VMNjZ0?=
 =?utf-8?B?dDVmN2xYSTlSdlhsWTFYZlN5UVlRVDJDSkNTaVk0ZWxGci9XVmdtUjYvN1Ju?=
 =?utf-8?B?OXhUclUvSWZSb2RWU202TVR6UFZZbmJpemVDRm4xZ2ZZcVkwNzYwYmRML0M0?=
 =?utf-8?B?dWxtSEMrY1U0UjFzNllJUlhFWDFTOVdzWThtbjJGUm95VytIbkN6ZUZGK0VS?=
 =?utf-8?B?Yi9WMUhFa2JLUEhlTXE3Sy9LUm9jNWM0VGVsQ2ZwN0t6bmdaaHpHeGxBWFpv?=
 =?utf-8?B?Nlh6VTlXeElpWHZMYllTdWFURkFVckFnam9XbDhiNXVTWXZ3VU03bGdDZERL?=
 =?utf-8?B?ZjBOZENkSWNyek5SNDhNZnNoSWFSZlZ0U0VucENxNXcrRHVQWXhCL1U2ZWdl?=
 =?utf-8?B?M21ZQUhlcS9jZmZsMjlsOUNXMVNLcklLVnJCU0FmV1RGWW5lSGUrYmdBMzFJ?=
 =?utf-8?B?VFBNSlpIU1lkQSsyUEh2UkppZWU0N0IzS2o1OGw1NkNvVmtaRGIrR1ozT0tN?=
 =?utf-8?B?TFFUdnF5SlpDS2txYXM0aERmYXY2aWZ3VDdDb3ZkUDZlNXJTL0RBTXE1c3Zl?=
 =?utf-8?B?RlhKcWxYaXR3NjFQUVFUNmpGdEhua0VLUHhrTHE4L3NoWnR2N3Y3QmpYRXZk?=
 =?utf-8?B?emlnYmxKUkFFTnFFYUR4bmJScWtZVGg5MlRFTW8xbEVnaENac3VYWG9NZHox?=
 =?utf-8?B?M05zVk9mOFA4ZDU1d3pyakdrd3NHSk9xdU9seUJlcDl4YVBuR3RqUnhLdHpy?=
 =?utf-8?B?TkJDOE9NTE51bTdKdFBheTJJMUtkQUtNTkM2cnlNeGl2cFVqUldiaWpTNWo2?=
 =?utf-8?B?VmpQSExkTTZxd3k2MEthTjZOQUtnUE44ZGVLc3Jpc01YS2x1VXd2Q3ljRVdz?=
 =?utf-8?B?UEZpczVUUktXNFhhaUdWWDBoS2owMlZqOWNjdEpxc3F0ZnpMeDEvQUdVZ28y?=
 =?utf-8?B?NUhsQnllNjBSRDFpUVlJNWE0VWxLQWxhalJuN0QyVERHbXl5YzdlTm1VNWRJ?=
 =?utf-8?B?ZTd2OHQvdG13MlF0OXozbzJkNjFMUEVYMnVMMExjZ2pVZDRvZzVHOHJJWU1F?=
 =?utf-8?B?Q1VoMHdqSXlJa1JqZmpwY2tWS1BlNnFHSzROY3dTRXlUK3czdnk3QXEzbWg0?=
 =?utf-8?B?Ri9XVElSUWRtRklJQU5naHV2T2kvdTQ4S0RQb0pQUGg3VjlSWStkRmtXcERr?=
 =?utf-8?B?dU05MGRQQ0ZvZHFRbDNjZmlBUzBxWndSaUlaWmJmZ1Q2eVJFbnhuRklnZEtJ?=
 =?utf-8?B?M2pxaEVlbVVUT29Jak1MbUUrSllIQmVIQWcxN0RsNHFXL2loaktWUitPd29q?=
 =?utf-8?Q?6X/pQ2DXletUF4YI=3D?=
X-Exchange-RoutingPolicyChecked: ahRoXxoPyNzj9MoJcs3qkSMuP1lkLKS8BYP/YwYYMFmW36wdua/rUD2SFS3lOsLjULeptzF/OA2tIbYFGDHhB6NYPnKQ5Tp+yMdWvirunu6Bgru9wl5nXu35UEMFdEcnqlQUKLgbF2xlEjs8NYbmqn2f6H0PD67nYQCHp8J++IouafpCmA+ToPpQkuGr7GMoy2jvgxdKpt7szzQA/OO4j3ibvG2bcaxwyYm5ptrilwwKv1Rv6l71uGdYb/9+h/UAuYbkbpVQMzTz0x+rvm1OHVqYf5yTjuq6BRH4X1o+bHalQBhHQd+imkKhgoMC4cfJY38G/XKyXv1PZrOKzdwp5Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 898ea243-341f-470d-3d39-08df55dc309b
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:07:10.7262 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SM1zxt7EcvIFcX1+lyZ3HyHgif4IezNHHHin8D7TWyhwWpXM26N0Bouab3fYy3XYcoNNwNtmaxrxbwF9AXAhaiv++lrA7o23j/p4b6PgJ/A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB425752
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

Hi Sebastian,

On 2026-12-08 at 14:08:26 +0100, Sebastian Brzezinka wrote:
> xe_populate_engines() used the leftover asprintf() length in 'ret' to
> detect failure, but that value is also positive on success, so real
"that value is also positive on success" -> "that value is also
non-zero on success".

with that changed:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

> errors (bad PMU config, asprintf failure) were silently ignored. Keep
> 'ret' as an errno-style error code instead: reset it to zero after each
> successful step, and treat any non-zero value as failure. Also fail
> with ENODEV when no engines were found.
> 
> As these errors are now reported, release what was allocated and close
> the card fd on every return path instead of leaking it.
> 
> xe_pmu_init() did not check the result of igt_perf_type_id() either. It
> returns 0 when the PMU device does not exist or its type cannot be read,
> and 0 is PERF_TYPE_HARDWARE, so the engine events were opened with a type
> that has nothing to do with the xe PMU. Fail the init instead.
> 
> xe_clean_up() freed gputop_dev->pmu_device_obj (always device 0)
> instead of gputop_dev[i].pmu_device_obj, corrupting or leaking memory
> when more than one xe device is present.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop/xe_gputop.c | 66 +++++++++++++++++++++++++++++++---------
>  1 file changed, 51 insertions(+), 15 deletions(-)
> 
> diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
> index 0fdb7fe3f..543e7b9f0 100644
> --- a/tools/gputop/xe_gputop.c
> +++ b/tools/gputop/xe_gputop.c
> @@ -65,7 +65,7 @@ void xe_clean_up(void *obj, int len)
>  			}
>  			if (gputop_dev[i].pmu_device_obj->device)
>  				free(gputop_dev[i].pmu_device_obj->device);
> -			free(gputop_dev->pmu_device_obj);
> +			free(gputop_dev[i].pmu_device_obj);
>  		}
>  	}
>  }
> @@ -128,13 +128,16 @@ void *xe_populate_engines(const void *obj, int index)
>  	uint64_t engine_active_config, engine_total_config;
>  	uint64_t engine_class, engine_instance, gt_shift;
>  	struct drm_xe_engine_class_instance *hwe;
> -	struct xe_pmu_device *engines;
> +	struct xe_pmu_device *engines = NULL;
>  	char device[30];
> +	unsigned int i;
>  	int ret = 0;
>  	int card_fd;
>  
> -	if (!card || !strlen(card->card) || !strlen(card->render))
> +	if (!card || !strlen(card->card) || !strlen(card->render)) {
> +		errno = ENODEV;
>  		return NULL;
> +	}
>  
>  	if (strlen(card->card)) {
>  		card_fd = igt_open_card(card);
> @@ -144,11 +147,16 @@ void *xe_populate_engines(const void *obj, int index)
>  		fprintf(stderr, "Failed to detect device!\n");
>  		return NULL;
>  	}
> +	if (card_fd < 0)
> +		return NULL;
> +
>  	xe_device_get(card_fd);
>  	engines = malloc(sizeof(struct xe_pmu_device) +
>  			 xe_number_engines(card_fd) * sizeof(struct xe_engine));
> -	if (!engines)
> -		return NULL;
> +	if (!engines) {
> +		ret = ENOMEM;
> +		goto out;
> +	}
>  
>  	memset(engines, 0, sizeof(struct xe_pmu_device) +
>  	       xe_number_engines(card_fd) * sizeof(struct xe_engine));
> @@ -159,13 +167,22 @@ void *xe_populate_engines(const void *obj, int index)
>  	engine_instance = pmu_format_shift(card_fd, "engine_instance");
>  	xe_perf_device(card_fd, device, sizeof(device));
>  	engines->device = strdup(device);
> +	if (!engines->device) {
> +		ret = ENOMEM;
> +		goto out;
> +	}
> +
>  	ret = perf_event_config(device, "engine-active-ticks", &engine_active_config);
> -	if (ret < 0)
> -		return NULL;
> +	if (ret < 0) {
> +		ret = -ret;
> +		goto out;
> +	}
>  
>  	ret = perf_event_config(device, "engine-total-ticks", &engine_total_config);
> -	if (ret < 0)
> -		return NULL;
> +	if (ret < 0) {
> +		ret = -ret;
> +		goto out;
> +	}
>  
>  	xe_for_each_engine(card_fd, hwe) {
>  		uint64_t  param_config;
> @@ -189,23 +206,39 @@ void *xe_populate_engines(const void *obj, int index)
>  			       class_display_name(engine->drm_xe_engine.engine_class),
>  			       engine->drm_xe_engine.engine_instance);
>  
> -		if (ret <= 0) {
> +		if (ret < 0) {
>  			ret = errno;
>  			break;
>  		}
> +		ret = 0;
>  
>  		engines->num_engines++;
>  	}
>  
> +	if (!ret && !engines->num_engines)
> +		ret = ENODEV;
> +
>  	if (!ret) {
> -		errno = ret;
> -		return NULL;
> +		qsort(engine_ptr(engines, 0), engines->num_engines,
> +		      sizeof(struct xe_engine), engine_cmp);
> +
> +		ptr->pmu_device_obj = engines;
>  	}
>  
> -	qsort(engine_ptr(engines, 0), engines->num_engines,
> -	      sizeof(struct xe_engine), engine_cmp);
> +out:
> +	xe_device_put(card_fd);
> +	close(card_fd);
>  
> -	ptr->pmu_device_obj = engines;
> +	if (ret) {
> +		if (engines) {
> +			for (i = 0; i < engines->num_engines; i++)
> +				free(engine_ptr(engines, i)->display_name);
> +			free(engines->device);
> +			free(engines);
> +		}
> +		errno = ret;
> +		return NULL;
> +	}
>  
>  	return engines;
>  }
> @@ -255,6 +288,9 @@ int xe_pmu_init(const void *obj, int index)
>  	int fd;
>  
>  	type = igt_perf_type_id(engines->device);
> +	if (!type)
> +		return -1;
> +
>  	engines->fd = -1;
>  	engines->num_counters = 0;
>  
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
