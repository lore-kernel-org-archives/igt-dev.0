Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED9A606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D4h8u23Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7562D10FD64;
	Tue, 15 Dec 2026 10:30:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E674B10FD4E
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797330586; x=1828866586;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/tZa1fNbQvTa6kEPeUeC0GjJMg3E13CPm3DbrbGO+h4=;
 b=D4h8u23ZFU1EJgEoP8Nn8FDwL35z69zikwW6Ou0/C7abhKtcaiE5fgW/
 uu27vlAXw6ZFMKFLKQQCFFD5ze3r4CwbMN/EdPo/eCPuMW8c1m6aAclek
 ExQb+AOmRgZ6kzlqHxtP3Iae9Hgi339iNiluidmxdRkCzaCt7PQ+N5+cF
 5CRjuGiV6sbhQp2RIN2TspwK/nsE1OquEueDldQszt7twLR+c5vgBGKRu
 rIiHhqex9gw5paz923KCY6vNLScMBp+WP6APth165wrJjmIqG3bNe8g3g
 8cVTz4BYj553FbAbBCzdrXfudvNppXSLdFiEHco0TTYtK3kQw9muXtXsc w==;
X-CSE-ConnectionGUID: q7/f9uypSUeOHVxIRV3agg==
X-CSE-MsgGUID: MAs4cHSlRFitY6DkFVf/cA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6398490"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6398490"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:29:46 -0800
X-CSE-ConnectionGUID: epqkeagwS+aUk3+41HA9+A==
X-CSE-MsgGUID: leKkGLWVRueG2QYiPLvupQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16789258"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:29:45 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:29:44 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:29:44 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:29:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RW3Y8QmhzoQuTZut+XWW4wzyXJRDOXH3AbcOSxg6SBVPTQRw+7vadhjFnWfP6VdsslcawGcNzHtF8a7GZcTbWX3hMuszv2BovtIKBOqBZHtNgH6ge5CcgHFvQ4O8wvj92b6Fb+qohqShJRH/mN5wYXOIwEI1py5Y8zo5xnCyy5xwg9V2zNvvdUZ3FQHSnh2dMf12yV0/nNzi6+WG01TpsfsO5D5m7ZzbIyWDEA8+cq5JJ0i/YQwVqJS9GVAITqX8krd4KQhM13WJrw26xaBL0TfnoBhSRwMQfnkVwipCcNDO0GBDQjnt6W/pKnXhLoCV/zHiMLg89p5qgZJhW7HwWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/tZa1fNbQvTa6kEPeUeC0GjJMg3E13CPm3DbrbGO+h4=;
 b=xmVvq6A7HUrw4P5EgBpso772Ur1FWvdGJ9XObJfUB1xWy8RGImCqsGhQTfxztAPqz7J3phPChAQ8oaGsmEzzTKQpdNgckkK5dGF3phwz5oNA4c8uqt8wyrqxpy8MkOJhSCkmZhACviTytBzRqqt3NMhI9DvyPDmVLOALCzGPZurZHCE/qdJPYyqlHs3dEZ8NQuj9e530aitqSH9h+fmlU08eCTLOuCfmcP6atdSFqAPZ+JxkDDgRhGDBhDqd6T1K5Fp+cqWj1oZxmzCW69oLs5aXHAsImpXgTed2Doyt/T3oTA1s9mITK25ev4kgI2E6cAKu4EFjuVaOqi12Mjp0+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB352303.namprd11.prod.outlook.com (2603:10b6:8:50f::18)
 by SA3PR11MB538038.namprd11.prod.outlook.com (2603:10b6:806:589::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 10:29:43 +0000
Received: from DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b]) by DS4PR11MB352303.namprd11.prod.outlook.com
 ([fe80::c82:2fc8:5d51:9a1b%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 10:29:43 +0000
Message-ID: <bde81e6b-a02c-4fd1-8068-8421d4a8f82c@intel.com>
Date: Tue, 15 Dec 2026 11:29:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/16] lib/gpgpu_shader: add platform agnostic shader
 exception config
To: =?UTF-8?Q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
CC: <igt-dev@lists.freedesktop.org>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Dominik Karol Piatkowski
 <dominik.karol.piatkowski@intel.com>, Jakub Legowski
 <jakub.legowski@intel.com>, Sai Gowtham Ch <sai.gowtham.ch@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-11-93a5a8f34274@intel.com>
 <cemf5vpsftvxgyyyxixvodz6bre4ozpnlx7ancsv6eu2hkf2as@pb5vwkdnfjuc>
From: "Hajda, Andrzej" <andrzej.hajda@intel.com>
Content-Language: en-GB
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <cemf5vpsftvxgyyyxixvodz6bre4ozpnlx7ancsv6eu2hkf2as@pb5vwkdnfjuc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1PEPF00005B7F.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::607) To DS4PR11MB352303.namprd11.prod.outlook.com
 (2603:10b6:8:50f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB352303:EE_|SA3PR11MB538038:EE_
X-MS-Office365-Filtering-Correlation-Id: f36e2e37-5669-4a71-fcec-08df5a96554c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|56012099006|4143699003|11063799006|6133799003|22082099003|18002099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 66tkN07worXL31kGDUS5LowWRtwp0727ZWMTpq08xw+V2g/YNAzi71GH5Iik5Wyb1ig2Cq0tXvcZmmzhp5uGiFHq1h8wkcwBSmOySsxcpK1/SepTcOp3ONVzH3TvaUAdPwe8Tnyk1/1E+PpKGaPaITRstldOAsK3sDFxPATRSLvq4Nmz1fu3ApAADHYFyqeSGRs5nuBpad2hW+kwW4yb6CygZsgp94lTT0Fl+y+BZRlaOskziuzpMTtDC5HjXmtDLoaK9x7/Hli18S1Fn/3mRTlNSSD6atSikcsMh/gpLNZ6+4SUiza4sD+VbYkmi/ojZjDBQ8S+9GvdXHERvbobRf0jqV3c6N9bfP1Kye52fIrEpo5MB8UmexccvoRexlOH+psGbQvZDuHgDUfu+UbAxLCPeIbgoqaBL+DoOxD2Xp79M3/dSRG0rHmBjdeM4P0fuyBWvN9E6KRfNEf76an6GlSWfsFysLbyE10i2sVO4OSJdebx39ixBjIcgY7N9q2hMJrj0J+DzlZnRM2iVQ8/zXJrUFvsU7R9GU47jqkXdpFOjjhKbtirLE6G/UEcEf5vZVmMOJLwMRaNOc0m4w9lK7Aw1edaurnyDSGMwYMq9H7lRFliYeIKS2TXfDUONmiJyrtLH5aIe7a8bZQ6iDyI21bzdDFkRBycEh+grz+9nn4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB352303.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NzRZQU1aRmpUYmdlRXVGSFpWd0g1QmpsbVZadWJBcnYxMGQzUk8xV2xBRndO?=
 =?utf-8?B?dlNiU0FOQ3E5ZUxKZmk0TElyRFR5R3R5dXBtN1pkL2hPK2ZGK1J6U0s5VmtB?=
 =?utf-8?B?TGxSa1g0dHNPellFeXZzKzduOHVkaXpFZ05NN0VOK3JWOFhMS09JUlorRWx1?=
 =?utf-8?B?OW13bVFBVFRBVzNJckViOERzMXdYSzB4VFNKczI0S0J4VkdXdngxOGxPY2tG?=
 =?utf-8?B?cUxGVi84WklIUzV4RittUmpWRWFybmsxT0VNN0RyWDFvb3BWNmFlK3RNVm5R?=
 =?utf-8?B?MXF3clFubDhXRTd2Sm9LL083SUd0cjBkc1NOQXdnTkZLVnJ1OHFoSGIwMG5X?=
 =?utf-8?B?bjdPZERGMktMSGQ4eFZyZE5GZzNEZ2RXRGMrMTg1U0pMZWg4TE9hc0RNTldn?=
 =?utf-8?B?RnpxOWNpWmhnSjhjS0dBMEM2UnV5cDYwdllOeFlWOHR6S1oyYy9Qemk3c2ho?=
 =?utf-8?B?Y3lJc2VBU24wd2VzQlU0NklvUGNWWTBzMXZXV2ptZkcvRmk5OGIyZ3RKV0tQ?=
 =?utf-8?B?UnRrd05QRlcvY1k2VmxGV2tVU3EwZmVhMHA4eG9Wd3NJWWp6VHEwTWpzY1ZO?=
 =?utf-8?B?dlQzYkpkZVJ2SnZaN09jYmswTjcrYU1IRlNjT2JVZ1E2OUI5YVMrN2REMWhy?=
 =?utf-8?B?OTVYUHZsWUxPQW1hSkdYRStxc2UrUDFXcXFBYVE0NmQxK0lWZ2xBWVBldW9V?=
 =?utf-8?B?NUNsQ1ljRS90UGFpcndheFBNQXd1c1NjSmdzNVYrai9rbmszOFpGZnRGbTRT?=
 =?utf-8?B?QVlLNFdsdDlnMjFidnBJWG90V2FrMW4vUHYxTlJJcXVZcGU3OHVEdVg1alRV?=
 =?utf-8?B?QnArTEhyakdFZXpPeDgyakxUSUIzbXhBbHg3SngyTkMrWnQ4MENaSEp2Q1lI?=
 =?utf-8?B?ajZOMmpmUWpZRlRleWRSRFFDMVpGazNwNzR4MUxDTzh3czVJd2VBMVBYY2hG?=
 =?utf-8?B?MUJXbkwvUmFZRnI1Vnh4VDF0RGNRUTFSNWVCRlZaaW93enFqYUxJNStjNjNS?=
 =?utf-8?B?NjVyM1BGYmp6WU9HYUdod0hvMDA5dWVZdVFHNGhlRXUwT0UrbVZNQWx3d3lJ?=
 =?utf-8?B?dVhBdFZDOEdOOW9RQlJUWG0zUGd1NXhMRlFYNlF3UHNTSlpDMFVYczBLUU9V?=
 =?utf-8?B?WCtUTWVSYXFXMmRZT2RWcVpxR2xvWW15blBnSVJaOGdnREhnTkFpaEVDUVZF?=
 =?utf-8?B?bDMvOEd3dE1OaE05R3NxU0JkaDdMeHNqSEsvYW51RUhSZHpEZm5YY3NlSFJr?=
 =?utf-8?B?M0xuck82cUxMeWZJcU00ekZyZVo5Q05tSEtOVC9BSXVIazJqWWJOelk2L1Fp?=
 =?utf-8?B?U0hQYU4rcXJ0KzFqVzVjU3V6STk3cnhoVTBHTHFaYkJCdEhRanNWWVFpV0o5?=
 =?utf-8?B?NEE5NEZPN0M2RVNldGQrSG9HdnFVTE0vS1pxRndnY1NCV1Bkb1o1bjlxa0ls?=
 =?utf-8?B?ZXA2VnpzTFB1Z1A3WjBHTFA2RHBmM3M2ZXpxV3dZUDlvbVdEdnFlREYwMlpF?=
 =?utf-8?B?MkZ4a0RDaEgzQlczSFh3ZGlkb3U0NThQRUdudW5mcnNRM1hhT1hMT2VnSldi?=
 =?utf-8?B?c2NGVUJSaVBKTVI1bEdwVkVoek41cEVhZHMwTXViL0RoT0pYTTArK3NxR3cz?=
 =?utf-8?B?RU5maVNURWU0aGdrNWdhMWJ0YWR3cy9kUlRNcjJJeldXY1dzOTZoZUh0bTFz?=
 =?utf-8?B?d0JETVhJdG4wbFlibUt5Z3hlZ0MxV1EyUS8zaGh5WExCUEovbkpNTllOSUFx?=
 =?utf-8?B?dW8rNEVPMkdjWDdOK00vem13YnM0WlBFbWdqWWVGdXpsWlpadzA0eWZuM3FP?=
 =?utf-8?B?TGlhNi9lR1ZhamJaNjIrOURZcDNrQ3ZnbDFqbjJhTzdoZjY4Q2dYUnpMY1Mv?=
 =?utf-8?B?YmFaSEtHTElBRWhLVG9iRHBnSjkreC84cGF0MlFyR29nMFFRSmlyeWwyN2Nr?=
 =?utf-8?B?azVKRmQwY3pPR2JIQ3dEV0QyaFVhSFJyRXVHbzZHazdwNmV3Mmp6aEkyaHc5?=
 =?utf-8?B?UjlaNy9Bbko5RnVuZW1pUWo5NCtPM0VVZFRjWHpxNEFUTGMyVGNvQnZ4cHor?=
 =?utf-8?B?VE5ycHBVTTVmV2pGQXRielE3M3BlQzNrOEE5Nnc4VTZVamVEYTczbEE0QjRy?=
 =?utf-8?B?NHdXeUpjWG10alArSDhOeHNHN3lQL0F1TmJWa1EyajRwSHl2akVNMnpJK21a?=
 =?utf-8?B?TUsvOEYzU2d2bTRVcGYzQU1uNlg3OUdhb1B2bCtVaUlPNUFnejRramFWWGRN?=
 =?utf-8?B?ZzJmWFBPSmdmV2o4ZTNjZkhQbEh2d3V6ckpHZkhCVkpHNk5lV1gydWtIOEl2?=
 =?utf-8?B?UmJ0ZE83QnhJMmJ0c25YS0dyRWlOdnlQRkRUdTF2RDE5dEJYS0ZXZz09?=
X-Exchange-RoutingPolicyChecked: AnlmjLML2TzsMCAEore3hYwafDETSdLVJCR93R0qOriib4IL27SidwbDPEjo75mCtw/mONszQiH6P/qkHKB6SVY1vyMUjqLTRsofCz6OW+0TSpU2FyLlXuNVWa24nNB6gY998xeBLKvhpn98jLSXCN1JkrAs+3IkfdVM5ik1NFM5gciE/a3VF4LxdeIKi3DopFdmIjdH/JdxXVNSnysq1yQ/J9YHs/Nj/L8E500E7Bz05l+vGPwQh4vvYF9niezOPli1x/NptARwqiBEy6C5610QcZUrTXq6u5UHPlJCwHinIMC/LkE+aaRwZSYXDoSiYbQDuaA7ikH9hg47+dyI3Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: f36e2e37-5669-4a71-fcec-08df5a96554c
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB352303.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:29:43.3361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P8dtJ1cd/6rOBuEfS1qWXoN1IUsZLEWq7VuPUF4Jw9313cplt5VjM+oSyXZESam7YuwmTe4TDrHBEoKa3Ckpvw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB538038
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


W dniu 15.12.2026 o 09:41, Zbigniew Kempczyński pisze:
> On Fri, Dec 11, 2026 at 03:31:03PM +0100, Andrzej Hajda wrote:
>> Making agnostic shader exception config allows to avoid using
>> per-platform configuration bits and spreading them across
>> multiple test files.
>>
>> Signed-off-by: Sai Gowtham Ch <sai.gowtham.ch@intel.com>
>> [ahajda: extracted out from original patch exception_config stuff]
>> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
>> ---
>>   lib/gpgpu_shader.c        | 12 ++++++++----
>>   lib/gpgpu_shader.h        |  9 +++++++--
>>   lib/gpu_cmds.c            | 26 +++++++++++++++++++++++++-
>>   tests/intel/xe_exec_sip.c |  6 ++----
>>   4 files changed, 42 insertions(+), 11 deletions(-)
>>
>> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
>> index 74e2796c2ee8..e9c36ce89dbb 100644
>> --- a/lib/gpgpu_shader.c
>> +++ b/lib/gpgpu_shader.c
>> @@ -85,6 +85,11 @@ static void emit_sip(struct intel_bb *ibb, const uint64_t offset)
>>   	intel_bb_out(ibb, upper_32_bits(offset));
>>   }
>>   
>> +static bool should_enable_illegal_opcode_exception(struct gpgpu_shader *shdr)
>> +{
>> +	return shdr->exception_config & SHADER_EXCEPTION_INVALID_INSTR;
>> +}
>> +
>>   static void
>>   __xelp_gpgpu_execfunc(struct intel_bb *ibb,
>>   		      struct intel_buf *target,
>> @@ -105,7 +110,7 @@ __xelp_gpgpu_execfunc(struct intel_bb *ibb,
>>   							      shdr->instr,
>>   							      4 * shdr->size);
>>   	idd = intel_bb_ptr_get(ibb, interface_descriptor);
>> -	idd->desc2.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
>> +	idd->desc2.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
>>   	idd->desc6.num_threads_in_tg = shdr->num_threads_in_tg;
>>   
>>   	if (sip && sip->size)
>> @@ -169,7 +174,7 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
>>   	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
>>   
>>   	xehp_fill_interface_descriptor(ibb, target, shdr, &idd);
>> -	idd.desc2.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
>> +	idd.desc2.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
>>   	idd.desc5.num_threads_in_tg = shdr->num_threads_in_tg;
>>   
>>   	if (sip && sip->size)
>> @@ -218,7 +223,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>>   	intel_bb_add_intel_buf(ibb, target, true);
>>   	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
>>   	xe3p_fill_interface_descriptor(ibb, shdr, &idd);
>> -	idd.dw02.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
>> +	idd.dw02.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
>>   	if (sip && sip->size)
>>   		sip_offset = fill_sip(ibb, sip->instr, 4 * sip->size);
>>   	else
>> @@ -333,7 +338,6 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
>>   	shdr->large_grf_mode = false;
>>   	shdr->simd_size = 16;  /* Default SIMD size */
>>   	shdr->hw_local_id_generation = false;
>> -	shdr->exceptions = 0xffff0000;
>>   	igt_assert(shdr->code);
>>   
>>   	return shdr;
>> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
>> index 4b343799f709..5318660efb62 100644
>> --- a/lib/gpgpu_shader.h
>> +++ b/lib/gpgpu_shader.h
>> @@ -11,6 +11,12 @@
>>   #include <stdlib.h>
>>   
>>   #define GENISA_BF_DBG_EXCEPTION		REG_BIT(30)
>> +#define SHADER_EXCEPTION_BREAKPOINT	BIT(5)
>> +#define SHADER_EXCEPTION_FE_FEH		BIT(6)
>> +#define SHADER_EXCEPTION_PAGEFAULT	BIT(7)
>> +#define SHADER_EXCEPTION_INVALID_INSTR	BIT(8)
>> +#define SHADER_MEMORY_EXCEPTION		BIT(9)
>> +#define SHADER_EXCEPTION_OOB		BIT(10)
>>   
>>   struct intel_bb;
>>   struct intel_buf;
>> @@ -24,8 +30,7 @@ struct gpgpu_shader {
>>   		uint32_t (*instr)[4];
>>   	};
>>   	struct igt_map *labels;
>> -	uint32_t exceptions;
>> -	bool illegal_opcode_exception_enable;
>> +	uint32_t exception_config;
>>   	uint32_t num_threads_in_tg;
>>   	bool large_grf_mode;
>>   	uint32_t simd_size;
>> diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
>> index c3519f50eaf0..d2eae0a1c58e 100644
>> --- a/lib/gpu_cmds.c
>> +++ b/lib/gpu_cmds.c
>> @@ -1067,6 +1067,30 @@ xehp_emit_cfe_state(struct intel_bb *ibb, uint32_t threads)
>>   	intel_bb_out(ibb, 0);
>>   }
>>   
>> +static uint32_t calculate_state_compute_mode_exceptions(struct gpgpu_shader *shdr)
>> +{
>> +	static const uint32_t STATE_COMPUTE_MODE_ENABLE_FE_FEH = BIT(15);
>> +	static const uint32_t STATE_COMPUTE_MODE_ENABLE_BREAKPOINTS = BIT(14);
>> +	static const uint32_t STATE_COMPUTE_MODE_ENABLE_MEMORY_EXCEPTION = BIT(13);
>> +	static const uint32_t STATE_COMPUTE_MODE_ENABLE_PAGE_FAULT_EXCEPTION = BIT(9);
>> +	static const uint32_t STATE_COMPUTE_MODE_ENABLE_OOB = BIT(7);
>> +	uint32_t exceptions = 0xffff0000;
> Shouldn't we only enable bits which we want to change? I mean sth like
>
> 	exceptions = 0x0;


We want both, enable provided bits and disable all others.


Regards

Andrzej


>
>> +
>> +	if (shdr->exception_config & SHADER_EXCEPTION_BREAKPOINT)
>> +		exceptions |= STATE_COMPUTE_MODE_ENABLE_BREAKPOINTS;
>> +	if (shdr->exception_config & SHADER_EXCEPTION_FE_FEH)
>> +		exceptions |= STATE_COMPUTE_MODE_ENABLE_FE_FEH;
>> +	if (shdr->exception_config & SHADER_EXCEPTION_PAGEFAULT)
>> +		exceptions |= (STATE_COMPUTE_MODE_ENABLE_MEMORY_EXCEPTION |
>> +			       STATE_COMPUTE_MODE_ENABLE_PAGE_FAULT_EXCEPTION);
>> +	if (shdr->exception_config & SHADER_MEMORY_EXCEPTION)
>> +		exceptions |= STATE_COMPUTE_MODE_ENABLE_MEMORY_EXCEPTION;
>> +	if (shdr->exception_config & SHADER_EXCEPTION_OOB)
>> +		exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
> 	exceptions |= exceptions << 16;
>
> ?
>
> --
> Zbigniew
>
>> +
>> +	return exceptions;
>> +}
>> +
>>   void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr)
>>   {
>>   	static const uint32_t STATE_COMPUTE_MODE_DW1_ENABLE_VRT = REG_BIT(10);
>> @@ -1083,7 +1107,7 @@ void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shd
>>   	intel_bb_out(ibb, dw1);
>>   
>>   	if (dword_length)
>> -		intel_bb_out(ibb, shdr->exceptions);
>> +		intel_bb_out(ibb, calculate_state_compute_mode_exceptions(shdr));
>>   }
>>   
>>   void
>> diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
>> index fc575cb45589..34de5a7cb761 100644
>> --- a/tests/intel/xe_exec_sip.c
>> +++ b/tests/intel/xe_exec_sip.c
>> @@ -57,8 +57,6 @@ enum sip_type {
>>   #define OOB_STATUS BIT(27)
>>   #define ILLEGAL_OPCODE_STATUS BIT(28)
>>   
>> -#define STATE_COMPUTE_MODE_ENABLE_OOB BIT(7)
>> -
>>   static struct intel_buf *
>>   create_fill_buf(int fd, int width, int height, uint8_t color)
>>   {
>> @@ -94,9 +92,9 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
>>   
>>   	shader = gpgpu_shader_create(fd);
>>   	if (shader_type == SHADER_INV_INSTR_WALKER_ENABLED)
>> -		shader->illegal_opcode_exception_enable = true;
>> +		shader->exception_config |= SHADER_EXCEPTION_INVALID_INSTR;
>>   	else if (shader_type == SHADER_OOB_EXCEPTION_MODE_ENABLED)
>> -		shader->exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
>> +		shader->exception_config |= SHADER_EXCEPTION_OOB;
>>   
>>   	switch (shader_type) {
>>   	case SHADER_HANG:
>>
>> -- 
>> 2.55.0
>>
