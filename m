Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E46B606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6N84HpO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16F311121F9;
	Wed,  9 Dec 2026 11:29:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 316141121F9
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 11:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796815724; x=1828351724;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bLWq77ShS6bR2N4lp0qu99gCGch7iGLzJ4YMechVonU=;
 b=Q6N84HpOatt3bSZcE5XvOvPp0fXJ8pCQ/2CJUN0va3ceBLqCQtisjhl/
 qdaxUryQkCpv9l2GI8L3rTkAyrQfO43InFfw0fYDbB/WRXoXvB2gxS/im
 7jA6I1XFtTBK0mje9OdGSKlQGA2cmgLYnzPsMoX3lu+ZdnKBAFZoNvmos
 n6G73b3gucT82vyZT1xF4t4cltEslsTxlU1qWd7SqkFgsBhvzPd37aN9W
 hKF/ohfAG+MoXB6U4ZfQ3ZAVN6GrGnGsCOTxJN8gkG1h4hQgwUVYhd0yE
 KgBKdOpy3yiJ0QF77ffO7iyH00qktfFZNciqIKdof90lZXdhB5SL3heDV Q==;
X-CSE-ConnectionGUID: fKbhh+k/T9GuEeVnPOAJ5w==
X-CSE-MsgGUID: QvE7VxvrTa+kthfUMcO+/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5794764"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5794764"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:28:43 -0800
X-CSE-ConnectionGUID: yijX5qrjQgei1b7u2ejrcw==
X-CSE-MsgGUID: pJMIUua2S7+qUnSRUy08Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15458398"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:28:43 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:28:42 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:28:42 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:28:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g/MpWpEYdmHKA+3My6ggYBSBI9nAMSXP4BZcY/t+nB7UR3V8JDb5Mjgi7EGnhWo1OOOCZeiatVvYoq3h0DqQ/vzwcpDkbMaTWWZPvYEKYbATpWelER4E0gy++7g5PWIoQVgsSZU5aTyGJkWLEr7T9b7hwObQMeRQKyJT4PRxVR7fYnw1ZjJM6X0/BtCLxwbVrPf5bauuK/v7FIccOWtyC7QVI3kPODhT6hl1k8q5oIAux1rU4Yh5wFKdBBFHrb5Egdz0mkp9ISAA2vvIqp3SAj6c+0NW+X9CGo0marcOkAV/jhP4VJONFLv2iRe5l6gF9Al6WGOA7kIh+kWoLSaDGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLWq77ShS6bR2N4lp0qu99gCGch7iGLzJ4YMechVonU=;
 b=GSNlal2wssrvgRcZrfLv4oIT2yg7NKjVGL5sPPMOSRypo/Gg2rJCSYd1uFtW6n2BUpxWSWYw4K0blIKFKbGdk0lWw9yC8+6joSvCW5I46DLKeZElmq03yhD7EyemHhHb5hMjZKDdhG+CJV36VEWDJRYe2W87HEmQtewxi4MAD2QDGEp0hxJ5un7g6MKpPvjOKRfdOiwiwxRVPYx2RIp/stkJWVLMYSXR5pPCYP9+qWCl5V8ApOPBcZ8Oai/IB478SN5Z9EC8QL/7nZgv4Le93ItmX1/irbR5gYDlDEpskSBW6sEr89h8hKMzsjzjuxu/7xa/wNXUtfunFQHRBhYFJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by DS0PR11MB7336.namprd11.prod.outlook.com (2603:10b6:8:11f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:28:40 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:28:40 +0000
Message-ID: <c05bec0b-dbb6-4cfb-9f7e-281bb99ce5a3@intel.com>
Date: Wed, 9 Dec 2026 16:58:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] tests/xe_err_injection: add CPER section
 descriptor validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <raag.jadav@intel.com>,
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
References: <20261116145410.1649875-1-ravi.kishore.koppuravuri@intel.com>
 <20261116145410.1649875-5-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261116145410.1649875-5-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0250.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::9) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|DS0PR11MB7336:EE_
X-MS-Office365-Filtering-Correlation-Id: 047eab69-4bd4-4c51-7030-08df55e792a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261022115727099003|56012099006|261102123227099003|261028144727099003|261026140227099003|10067099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: 1ox7TYv3A2tc/J5UEAtfe8EBGOxfFuuWQXK4RELUyFTrYUemh3k+nHvtKJdrjivUjStcB3IeYgjGgrCDgnjDXcSj7RxJWmhoV4spVdTelf5+yTZ0HTFEjPaVwpGOvPRzy+Jnhi6UI5vm6QXvUaRRTFszHiemCecHTcj2aFmKs8Txmj/hgEEXzNp/Vy16XbwhsC9zncEMD9p2ZUUhfTk7ouQFP/KdaisZ/YCZ9Ln5Mfuz4sG1tkyv8fL0GqISD28C7gtNBjepzcHyaPIuV4byc1KJUGep5Cxy5tKUhD8XXnd4Qt6uup0sNobpkhus9oOgzI6ZORGVBijl1E59RmMVLkLkfjAEfgf3kaKNPmoNSmbhEwAwtzYuaPkLQDrvYxX9g3QtXe5282aMy1w3TV4J19KrZmlFJGDSsTkyFvnCigRf2/EGWdClx/5R54DVnORRTzjenriU5JaakesphAPwFQlBgWVMn42vkISmeu4U0dv/KlIWb/GvGGiV40qnB8JyLS3CDcTUE7E9BLwYJP6ZkH1LdLPdYM4sDYHos7Z3uULiuXv7lTgXvFyRigIZ1F4s5bSkocWVQhdN3X1YKdIQcCgrd8H/JnTTE7ZKU/x/9J9JrMZdGDpCAI+UP5Offe4EwSFQwW55pKKCj3e7bob6QOvAuwgaZwDQYvizC8tNxjY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022115727099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(10067099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RVp6V1A2WGIralhkTkhiaFZHVC93WXJzWUgwMmpvREU4ODYwcVpYOFhEZkhC?=
 =?utf-8?B?bmtBaHlST1RuWDFwbFdpU25VT1dLa0Nseno0OWUvb3FIWHRnakl1RG5QRzZq?=
 =?utf-8?B?Q25nQ1cwWlJreEFmZ3BVY1duODBya0xOYXRYWWd1Nk4xZmNsT3FsOW9aVmJ6?=
 =?utf-8?B?aW5PeFk1Rk54R2RLeEJtOVFPSkZOQlMwWC9UcWxuNjAyR0J4YmVZSGlIUVFV?=
 =?utf-8?B?TEJzVjhGM3VuRFg1SU5oWUxCd0hWaTZjTTVmdmdoZUc3WmtmQ3o2OEtPY3dV?=
 =?utf-8?B?dUtyV2tXRXRsdkFoZmhYUWpHdUZ1elZBMkhzMEdGN2pOdGowYm5qUjZCcTV6?=
 =?utf-8?B?VlZYQVBQMmIzdjF0NGRFMklMeU5OR1VQRXZKWHhFaEZlazFDS0tjaVBiRnlR?=
 =?utf-8?B?RlV2QTNTZjB0Kytob3ZUQkNvNGNXUkhHeThoZnZUUVpVd1lERzNPWkVYaFFo?=
 =?utf-8?B?Y2VuSUZQZ2dNYS9UMUl4cWNnakF1TnM0RFdJOGlERlcydjRuTytQT1o4TWpY?=
 =?utf-8?B?WEk2OTh4cFA3Mm9hbGt1clBvS2FLUkIwaUlZUm9QSG50c05aa0NCTHNWT0l4?=
 =?utf-8?B?eGxveWhwbzkyTHZCVEw1V0dFM1RYZ3NMQUpqM1Q0TlQ0UmlIWW1KYlZrU0RO?=
 =?utf-8?B?WDNhVmhjSWRMdU1tWDNsUFBJMW9lZlczZjE1ZTlTbDljT3lPa09Qcjd2M1I3?=
 =?utf-8?B?a2pBYVNQY3ZWZ0QwSVc5TnNieU9CWE1MN3MxaVdvd3puWDZ5VG0vSW93MzhE?=
 =?utf-8?B?K1Z4c2lrc1ArdG1BRVB3RkdiQkJZUjBhc1dIclh6eExmNkMybGhvaXNBRHpl?=
 =?utf-8?B?WSt6YzJzVGJOZ0ZYUWJhV1dITGpVMVVDMTlQYVkvRDVLNCtJNm9IYXlEWTM4?=
 =?utf-8?B?cmMrcGlicWhwdW9rcG5GQVdqY3k4djd4VzFIbGxtdGtmbGR0YzlLR0ZZZFQ4?=
 =?utf-8?B?cE5HWVJ1dVFvaE5mdjZlL3E4QzFjaGMrSlRGTnVibS8xTWhYTDZveVc3K0J2?=
 =?utf-8?B?QmZKaEE2QzRIU3JSdXdjUjlTZk80d2M3RVhzSndnY1BraktZeVo4cUhFVXZy?=
 =?utf-8?B?UXdzWUc4ei9RajYwOWdrZ3ZnS2pXV0J6VE1jZXc3VzJWSFF5Q0xhUnZlSnNy?=
 =?utf-8?B?ZTFqVFp3cGtCaU1oTUVvNW5zQ3JDdlZUV2dyK1ZFQzVva3BJZDAzQ1BQUmlS?=
 =?utf-8?B?RDMyaWtFcmRGSkk1cWxiODl5Y0srSlk4RnI1M0l1cGJHMzk3R3hDUlQ4TlBa?=
 =?utf-8?B?amZMVEdlelJ6L25mSTNVVjFzc2RISUp4eEZ0NmR1SzlEMGI0aTk5V1doeEwx?=
 =?utf-8?B?OXFuSm1nb0doaGFCekJTZ0NBV29CZDNWM3V1SjFrdzhrYXVEWUlFeStMcU9V?=
 =?utf-8?B?Qk1EQmJic2Z3dHptakJrMWNrNTVUK3QraUkvVW0wUDNTNVl1c0VzUnY0Z3lJ?=
 =?utf-8?B?di8xTEJJYmNOS0k2VGNPT3JiY042RlY2Wm9EZ1dVTkV2Rkx2ODV1Z3BrVGpZ?=
 =?utf-8?B?V3VsUmtrRTNCUUpCNUdVTkdOSVk2WDFISHgydjh2TFhyc040ZFFmNUM3S3Rz?=
 =?utf-8?B?Qk9wK0E1czZvRUw5VHZpRVp2S3VHM2N0YmJ3UjNLMy9jM1FWa2NRYnpjdEdW?=
 =?utf-8?B?TGpmS01Ja3dKZFRqZG5XYmF5TXBzeUVtM01DKzgrQktvdi9LS0J2Z3ZyM1ZW?=
 =?utf-8?B?SXJZWXBJUG5OUHpyVlRCUTF3YUtwVzZrY3drWGZnMFF6NTdsbDZ5QllKaG1q?=
 =?utf-8?B?aDQxRW01ZE5nMTBpVUlGZ2QvNXpWOWhUSGdRUHAyd0pGZGx4MWc3QStBejlD?=
 =?utf-8?B?dXI2a1lTazU0UWR6aEpudmE0OWRtK0NRM0RIN1Npb0hwc2ZvQnF4cW1qQmhP?=
 =?utf-8?B?eC9MSE9CSUlDUUI1Q2FWcS85OVRqRVdXVjBSY0lDTTQydVp1eEJNQjhjWml3?=
 =?utf-8?B?dHBidHJFeHducnFXZ0w4M01HWTZlY1BNQ3J0NDlQczJ1L0k3YlozSHM3V2oz?=
 =?utf-8?B?cTl1UnBlN1ZOZEV1dGFJWlNPL0UrelI4T3hyb3grblc1NGJWWDVxMEw0S2Nx?=
 =?utf-8?B?OWViNlRpaWlrRThKbEZDNnJsaHZSK3ZwODRHSFMxOU45Q3lBOXNDTW1xUFNp?=
 =?utf-8?B?VldoaVpCNVk3TkdJRVFxNU5hRlpJY05SaDcrT3VRemt5bW82VHM3Rk5QcFNY?=
 =?utf-8?B?VllkWnZSUEZaalR1dHNRSEVoajM5ODVRK1orOTVudjZuUFlPTjJJMU9VZ1F3?=
 =?utf-8?B?KzFXdkV5UFA0MkJpa0RpaEhjUThYajJRU3B6S2Vsd2RqekNuL3hqSitQMy92?=
 =?utf-8?B?eTZENng2K1loeUd4SCs5S1prbFAvU01NOUdDM29DMFdkclh6NHRndz09?=
X-Exchange-RoutingPolicyChecked: OxUwDjks1vYtAPc8/rsACC52KRuHTkwK2zh54pT8MsyctebBqkBQ8TNhwXZ0BxrKof2XjziWcQvNQmj0GcsHfWCkK8eJZfsm9XeXttl80Kwhe97X4a86BGN+EirCRqj1aaC/PuGWd3txIvOnjFVkXuBtW2OoaBjxmy8NBkNnurKebZK2aWsJfFZZXXrd3b+T1Hm8gh3kjaJFm4fFcvB433zEheLNkyvQ+f5IaD9wg/d/VKU7DYj1Ci4hw9w13gQzJtmTLcF+/Y4Phs2AKLFm+vT7fsrGwKH/X60EZeR+22gBdHdpSFSxsJmcT3c929q0RodThyffDzRjVnY2zk7x5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 047eab69-4bd4-4c51-7030-08df55e792a2
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:28:39.9303 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /XG1SubraPy/pwY4dXdovPdcLy7YgUQr0uVR/OPJvJJ5xFFuLjtYmWqDQ0TKRys38Gq+cARTy4KpFR3B05zNTw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7336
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On 16-11-2026 20:24, Ravi Kishore Koppuravuri wrote:
> Add cper-section-descriptor test to validate the CPER section
> offset, length, revision, section type GUID, and section severity
> fields.
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v3:
>    - Cosmetic changes
> ---
>   tests/intel/xe_err_injection.c | 144 +++++++++++++++++++++++++++++++++
>   1 file changed, 144 insertions(+)
>
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 747a727bf..f9b88ebf2 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -754,6 +754,17 @@ static uint32_t hexbuf_get_u32le(const char *hexstr, size_t offset)
>   	return v;
>   }
>   
> +static void format_guid(const uint8_t guid[UUID_SIZE], char string[37])
> +{
> +	snprintf(string, 37,
The magic number 37 is used twice here, and again in 
actual_guid_string[37]. Would a macro be better?
Could format_guid be made more specific, e.g. cper_guid_to_str? The 
parameter name string is also generic.
> +		 "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-"
> +		 "%02x%02x%02x%02x%02x%02x",
> +		 guid[3], guid[2], guid[1], guid[0],
> +		 guid[5], guid[4], guid[7], guid[6],
> +		 guid[8], guid[9], guid[10], guid[11], guid[12], guid[13],
> +		 guid[14], guid[15]);
> +}
> +
>   /**
>    * SUBTEST: cper-validate-tracefs-event
>    * Description: Verify that the xe_error_cper tracefs event exists under
> @@ -941,6 +952,130 @@ static void test_cper_validate_record_header(int drm_fd)
>   	free(event_line);
>   }
>   
> +/**
> + * SUBTEST: cper-validate-section-desc
> + * Description: Verify the CPER section descriptor fields: section_type
> + * GUID matches INTEL_CPER_SECTION_ACCEL_GENERIC, section_offset and
> + * section_length are consistent with record_length, and section_severity
> + * matches the injected error severity.
Could this be shortened, e.g. "Verify CPER section descriptor fields in 
the xe_error_cper event"?
"matches the injected error severity" does not match the code. The test 
compares section_severity with the record error_severity, and no error 
is injected. Could the wording be corrected?
> + */
> +
> +/**
> + * test_cper_validate_section_desc - validate the CPER section descriptor which
> + * immediately follows the 128-byte record header.
> + *
> + * From the Intel Accelerator Common CPER spec:
> + *   header[0..127]  = CPER record header
> + *   header[128..131] = section_offset (u32 LE) — offset of section body
Is header[...] the right term? These offsets are from the start of the 
record, so record[...] may be clearer. Could "128-byte" be replaced by 
CPER_RECORD_HEADER_SIZE?
Could the non-ASCII dash be replaced with a plain "-"?
> + *                      from start of record header
> + *   header[132..135] = section_length (u32 LE)
> + *   header[136..137] = revision (u16 LE) == 0x0100
> + *   header[140..143] = flags (u32 LE)
> + *   header[144..159] = section_type GUID (16 bytes)
> + *   header[176..179] = section_severity (u32 LE)
> + */
> +static void test_cper_validate_section_desc(int drm_fd)
> +{
> +	char *event_line;
Could event_line be initialized to NULL?
> +	const char *cper_raw;
> +	uint32_t sec_off, sec_len, sec_sev, rec_len, counter;
> +	uint16_t sec_rev;
> +	/* GUID bytes from INTEL_CPER_SECTION_ACCEL_GENERIC:
The comment refers to INTEL_CPER_SECTION_ACCEL_GENERIC, but the header 
defines INTEL_CPER_SECTION_ACCEL_GENERIC_STR. Should the names be 
consistent?
> +	 * {ea9d8f84-4258-5227-8028-b9b13e6d58b0}
> +	 * In GUID wire format (mixed endian): ea9d8f84 4258 5227 8028 b9b13e6d58b0
> +	 * Byte layout in CPER: 84 8f 9d ea  58 42  27 52  80 28  b9 b1 3e 6d 58 b0
> +	 */
> +	static const uint8_t expected_guid[UUID_SIZE] = {
> +		0x84, 0x8f, 0x9d, 0xea,  /* Data1 LE */
> +		0x58, 0x42,              /* Data2 LE */
> +		0x27, 0x52,              /* Data3 LE */
> +		0x80, 0x28,              /* Data4[0..1] */
> +		0xb9, 0xb1, 0x3e, 0x6d, 0x58, 0xb0  /* Data4[2..7] */
> +	};
> +	uint8_t actual_guid[UUID_SIZE];
> +	char actual_guid_string[37];
Could actual_guid_string be shortened to just guid_str?
> +	int i;
> +	uint32_t rec_sev;
follow the reverse-xmas-tree order?
> +
> +	igt_require_f(is_dir_exist(XE_CPER_EVENT_DIR),
> +		      "xe_error_cper trace event not present at %s\n"
> +		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
> +		      XE_CPER_EVENT_DIR);
> +
> +	start_cper_tracing(drm_fd);
> +	counter = get_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
The same setup sequence is already present in 
test_cper_validate_record_header(). Could a common helper that captures 
the trace event and returns cper_raw be added? It could also handle 
stop_cper_tracing() and the event_line free on failure paths.
> +	if (counter < 0) {
> +		stop_cper_tracing(drm_fd);
> +		igt_assert_f(false, "Failed to read error counter after injection\n");
counter is uint32_t, so counter < 0 is never true. A failure of 
get_counter() is not detected. Should int be used?
The message says "after injection", but no error is injected. Could the 
return value be printed, e.g. (ret=%d), to differentiate the failure?
> +	}
> +
> +	event_line = wait_for_cper_event(drm_fd);
> +	igt_assert_f(event_line,
> +		     "No xe_error_cper trace event received\n");
> +
> +	stop_cper_tracing(drm_fd);
The assert is placed before stop_cper_tracing(). On timeout, the trace 
event and cper_on_query stay enabled. Could tracing be stopped before 
the assert?
> +
> +	cper_raw = parse_cper_event_field(event_line, "cper_raw");
> +	igt_assert_f(cper_raw, "cper_raw field not found\n");
event_line leaks on this and every later assert failure, since free() is 
only at the end. Could event_line be freed or copied before the asserts?
> +
> +	/* record_length for bounds check */
> +	rec_len = hexbuf_get_u32le(cper_raw, 20);
The offsets are magic numbers. Could named macros be used ?
  Offsets 20 and 12 are also repeated from the previous test.
> +	igt_assert_f(rec_len >= CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE,
> +		     "record_length %u too small to contain section descriptor\n",
Could the assert messages be made uniform? Some are conditions ("must be 
beyond", "must be > 0") and some are mismatches ("mismatch", "!="). They 
also lack the "CPER" prefix used in test_cper_validate_record_header(). 
Would "CPER <field> <problem>: got %u, expected ..." work for all of 
them, e.g. "CPER record_length too small: got %u, min %u"?
> +		     rec_len);
> +
> +	/* section descriptor starts at byte 128 */
> +	sec_off = hexbuf_get_u32le(cper_raw, 128);
> +	igt_assert_f(sec_off >= CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE,
This assumes section_count == 1. With more than one section, the first 
body starts after sec_cnt descriptors. Should the first section's offset 
be validated against CPER_RECORD_HEADER_SIZE + sec_cnt * 
CPER_SECTION_DESC_SIZE, or a TODO added for multi-section records?
rec_len is not compared with the actual raw dump length either. A 
truncated dump would fail in hexbuf_get_byte() with a generic parse error.
> +		     "section_offset %u must be beyond header+descriptor\n",
Same as above: Could the assert messages be made uniform?
> +		     sec_off);
> +	igt_assert_f(sec_off < rec_len,
> +		     "section_offset %u >= record_length %u\n",
Ditto.
> +		     sec_off, rec_len);
> +
> +	sec_len = hexbuf_get_u32le(cper_raw, 132);
> +	igt_assert_f(sec_len > 0,
> +		     "section_length must be > 0\n");
> +	igt_assert_f(sec_off + sec_len <= rec_len,
The u32 addition may wrap around and pass the check wrongly. Would 
sec_len <= rec_len - sec_off be safer? It is valid because sec_off < 
rec_len is already asserted above.
> +		     "section_offset(%u) + section_length(%u) > record_length(%u)\n",
> +		     sec_off, sec_len, rec_len);
> +
> +	/* section revision @ byte 136 */
> +	sec_rev = (uint16_t)hexbuf_get_byte(cper_raw, 136) |
> +		  ((uint16_t)hexbuf_get_byte(cper_raw, 137) << 8);
The 16-bit read is repeated here (same as rev and sec_cnt in 
test_cper_validate_record_header()). Would a shared hexbuf_get_u16le() 
helper, next to hexbuf_get_u32le(), be better ?
> +	igt_assert_f(sec_rev == CPER_REVISION,
CPER_REVISION is the record header revision. Should a separate name be 
used for the section revision, e.g. CPER_SECTION_REVISION?
> +		     "section_descriptor revision mismatch: 0x%04x\n", sec_rev);
> +
> +	/* section_type GUID @ bytes 144..159 */
> +	for (i = 0; i < (int)UUID_SIZE; i++)
> +		actual_guid[i] = hexbuf_get_byte(cper_raw, 144 + i);
Could this byte loop go in a helper such as hexbuf_get_bytes()? It would 
also avoid the (int) cast on UUID_SIZE.
> +
> +	format_guid(actual_guid, actual_guid_string);
> +
> +	igt_assert_f(memcmp(actual_guid, expected_guid, UUID_SIZE) == 0,
The same GUID is now kept in two forms: this byte table and 
INTEL_CPER_SECTION_ACCEL_GENERIC_STR.
Would it be simpler to compare guid_str with the _STR macro using 
strcmp() ?
> +		     "section_type GUID mismatch — expected GUID is: %s\n"
> +		     "actual GUID is: %s\n",
> +		     INTEL_CPER_SECTION_ACCEL_GENERIC_STR, actual_guid_string);
Ditto.
> +
> +	/* section_severity @ bytes 176..179 */
> +	sec_sev = hexbuf_get_u32le(cper_raw, 176);
> +	igt_assert_f(sec_sev <= CPER_SEV_INFORMATIONAL,
> +		     "section_severity out of range: %u\n", sec_sev);
This is a range check only. Since a correctable error is expected, would 
sec_sev == CPER_SEV_CORRECTED be more useful?
It would make the range check and the rec_sev comparison unnecessary, or 
at least stronger.
> +
> +	/* section_severity must match record error_severity */
> +	rec_sev = hexbuf_get_u32le(cper_raw, 12);
> +	igt_assert_f(sec_sev == rec_sev,
> +		     "section_severity(%u) != record error_severity(%u)\n",
> +		     sec_sev, rec_sev);
> +
> +	igt_info("\nCPER section descriptor status OK::\nsection_offset=%u\n"
Is :: typo ?  A single short line would be enough, as in the previous test.
Could guid_str be printed instead of the macro? It shows the actual value.
> +		 "section_length=%u\nrevision=0x%04x\nsection_severity=%u\nGUID=%s\n",
> +		 sec_off, sec_len, sec_rev, sec_sev,
> +		 INTEL_CPER_SECTION_ACCEL_GENERIC_STR);
> +
> +	free(event_line);
> +}
> +
>   enum xe_err_injection_type {
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
> @@ -975,6 +1110,7 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
>   enum xe_cper_test {
>   	XE_CPER_VALIDATE_TRACEFS_EVENT,
>   	XE_CPER_VALIDATE_RECORD_HEADER,
> +	XE_CPER_VALIDATE_SECTION_DESC,
>   };
>   
>   static void run_cper_test(enum xe_cper_test test, int fd)
> @@ -986,6 +1122,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
>   	case XE_CPER_VALIDATE_RECORD_HEADER:
>   		test_cper_validate_record_header(fd);
>   		break;
> +	case XE_CPER_VALIDATE_SECTION_DESC:
> +		test_cper_validate_section_desc(fd);
> +		break;
>   	default:
>   		igt_info("Invalid CPER test specified\n");
>   	}
> @@ -1046,6 +1185,11 @@ int igt_main()
>   	igt_subtest("cper-validate-record-header")
>   		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, fd);
>   
> +	igt_describe("Inject a correctable error and verify the CPER section descriptor in the "
Could this be shortened and match the SUBTEST doc text and the sibling 
subtest descriptions? "Inject" is also not accurate here, since no error 
is injected.
> +		     "xe_error_cper trace event.");
> +	igt_subtest("cper-validate-section-desc")
> +		run_cper_test(XE_CPER_VALIDATE_SECTION_DESC, fd);
> +
>   	igt_fixture() {
>   		xe_mmio_access_fini(&mmio);
>   		drm_close_driver(fd);
Rebase on top of latest IGT.

Regards,
Soham
