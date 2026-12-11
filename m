Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C070D606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PF+rj5SJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 789BF10E0E1;
	Fri, 11 Dec 2026 22:02:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2729710EF22
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 22:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797026484; x=1828562484;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=2sfqO3pWRVP0JS4vRRM2YaEoTuuZrVPDllCIxO4rzfY=;
 b=PF+rj5SJVr0aVFtmIkzuy1kWWwI8n020R26ASIOdgMbvoG04Zu0K2Yk5
 6/4BlhEJLuMspoiiboLn9VQUmNXmAWqE2KMWYwtBzZLRjFo09wsks53bn
 wyW0gvU0CruO1ZHw/TEJHg5o5mGZf5l2QgnhKSFJq5yxbxmOeyOXhqCYH
 d69ZOeeE3sHxmvxVLapzS6V+m9iDHSsuGqtX7wvppcz3EI5QCLUD6lXmh
 EYOrcLcdnKIPtyzrxZmtW1I0Xrr+Ko3MW22GFFOeRPgynrV1+elm4+0id
 1ENM/Fek3sPU8L3D/jGPfID43tatISOFqQp92u71aMgRqyB1Pd4KdtJOB g==;
X-CSE-ConnectionGUID: 6cKEfY+wSw2sPCa5QY16GQ==
X-CSE-MsgGUID: GA04VqhbSwCFOm7DsJBNjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5974727"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5974727"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:01:23 -0800
X-CSE-ConnectionGUID: yBTuujByTGKZBCtiDfcZIA==
X-CSE-MsgGUID: GK8dv16hRAq8RKQztVGUNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16385466"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:01:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:01:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:01:21 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.58) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:01:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QvMsRAqC/4yEgETqdq7b0e7GN86iyEJO+XOW6sTc9hC7EN0G4oSvBjM164FzoaleuxIH2ft0AJQSk/Nk/t7oEE8tsR4H+jy7UdFy7aGecUIqq5uiYiqWT1PuIAtnoVNe3NxeLy0d6SnVQ2k8kU//95B1qVPDcVWd3NogrJ2R6kCZyOfTdFYRilwum8H6eEJEs0+NNb3BFRiwzQ6pWvAhnLqzpVTNdh4bJohuG2pDO8SwNbilwk/IfxR4YGzsKibT0g4XFCLWFEVdNhE1f56mBgdlS+a8lBnOYKhdkavftLc8E9kFuArQc2uX4hu6M8IBtAECRus9wuaeFzvyWhDHWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2sfqO3pWRVP0JS4vRRM2YaEoTuuZrVPDllCIxO4rzfY=;
 b=xsyqWXi8brIGDOmFgVN332XX2iEGNkP7bT2DMU7A2Gfr8CEaquXXHMHnRgjLbQppppLeOf0Vo25O0gEpFl2rKYO81Kg7zHvx8XQgTyUX4NrUyPxbZa5dw8Hq+P144G8/KKYEWP+JzrkM2vs3F4x3XNm/880qCgtX2ixKmSCoNwT5YfgLwN2MgI7gNCWDoMhq14rxnsdnV8u+gNXFAsqbXWJN6hS2SHx6pp4TYNddoex7AzFmUekn0KUsRiIwt8xEwxnimyp26mCixXjGGG0payc/jIDdQjtPgleSSpy6+5o26Ed/pAu/N74YxbaSmlAAhF37Vv8zgLEGDBb7j4NiUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8019.namprd11.prod.outlook.com (2603:10b6:8:12e::18)
 by IA0PR11MB8377.namprd11.prod.outlook.com (2603:10b6:208:487::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:01:14 +0000
Received: from DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801]) by DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:01:08 +0000
Date: Fri, 11 Dec 2026 23:01:02 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v2 2/3] lib: Include igt_macros.h where
 ARRAY_SIZE() is used
Message-ID: <axxyIzY7ZdbZ4X8s@kniemiec-mobl1>
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <7fd48f43b1f5c7bb09c4c65a48dae25446baaf60.1796904868.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7fd48f43b1f5c7bb09c4c65a48dae25446baaf60.1796904868.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DU7P190CA0017.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:10:550::24) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8019:EE_|IA0PR11MB8377:EE_
X-MS-Office365-Filtering-Correlation-Id: 77dbde80-24b3-44b4-aead-08df57d242a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261026121527099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: qk9DvFFxTk1SkOMutGxsFyiOi8glvhAydZMx92/MgWQtJn1Kr5waBfb1mk99pZV8OArZ8NBhK9cpDtKeWxZdujLkDk6nb99SfklNqEbw7bSgMcAJehSG3KCAzpQ+7b7WCStMg7JjcejeRrFCdx1RkKnd+cr7m6XSmDcTL0tSyYO0w/G5Y9UjU6l+fPhx4fzD9jPLPO15RGyxcpiG17zsHl/pmVpLiWCt3tsiWps6Y9OYaQGoXk1VgCz+t8Y9KA4H1cCkj5xUvPhrLuz4Z6fca/TpXUXt2nNTif9pxz2RfUrZQtUG7zPX2kGbVQQfLQ/nU54OFQVNg2c1sXCFyVIU5aecE0LtZYjHx++Y8P4vKwOcQLNs7rdllWt0XiUTP7fYUFO778ImfNbSG6rOmDWF0letn+aqYQPmC0P1yv9fPun0/s+26i81cKQrQH8ydqVysDrFY15c//O1ROPILysvb3vNNVimBwO2t9Fvt/Z7JAcyh+EeXJ1UfJ/uU6qwsEwhUAMEvEgJSuAMcjQ1naaFTsHersTV7sI9oQ7d97s11UDDgy4GcmrsGLZ6CUUkwghk98dfVA0f4eSG1bI5IFCZuVWC9X8+KUlQu6sonGe294grgmfUXbKspYUOQ7HFx56WbypqlCZNTXEqVKnnmFG9ttNX2CazrgtBarksb7U8JQo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?KzA5a0d6TEYyK0hxL2xvd25rNEFxeVNnRUhWVEpTZHlUTU5tbGl0RVBzRmlU?=
 =?utf-8?B?aG5lY0RVOW52MWlmelAzUHMzL1lTMENvUGZwUDF0c1hSSHk1TGg5aXdXeWs5?=
 =?utf-8?B?SkNXbTRaZjh1K3dTMlgrVXo2enBwY1lMMGJmNVpDa1o3ZEo0b2srQW9hM21k?=
 =?utf-8?B?cURLN1lHWkxxSXdZVXlCZE02T1A0UHlWd1R1UE5veXRWdE85d3phMDhVQ3d5?=
 =?utf-8?B?YmthTktaLzZFZ2lpK1lVSVYwd1YvYnlhL3JJeVRnNllYNXJlTmJSUU9vRW96?=
 =?utf-8?B?MHROaFlqdWdPTVYraE13d3dWYjRlVmpLamVScm1rOXBHMVRJVXJkV2NrcTl5?=
 =?utf-8?B?cm54S09sMmFWWHlXdDVUZnhCZ0UycEdJamtoa0RVYzIreEU3MnAzWURaQnpC?=
 =?utf-8?B?MFAxbmNpMXJIVDRoV3NkWHp4eCtpcCt2eG5RZkUzbjI2dVVKbnJLSm1FVDRN?=
 =?utf-8?B?Ty9BTDZKVnQ5OVZ4TnR5ZHY5YkM0WWRlQ3dxdW9nalVtUDFSTjhzLzFiYzl4?=
 =?utf-8?B?cHE1MncrSEJJay90RDBJN2VjUmZNU2dFRW05dDJFcWxRZ3FGUmo2STgySDVv?=
 =?utf-8?B?RHVPcERjVlNpMnJKZkdieW5ucXRnaXpDOGhDRmc4K1hIWUwrQkk0d0dtV3dY?=
 =?utf-8?B?V1ovanM0RCtLa1BydDE2bTVNYWFpMmEzaGdpSThxYkhTbzcxLzBpNFI1M1ZO?=
 =?utf-8?B?SElUZVpnMmNTQWFrYU05WGZwQTBwaGtMeTlmdUlXQUJsRlBOS0FZQVVXcFFP?=
 =?utf-8?B?ekd4bzV3SlUyZWpWR1NLVEx0U2VCaFczZVRlUkdYa0Q3S3NkclZ2dG5URHEr?=
 =?utf-8?B?by83Ti92Z1RMUWtibURtNGxoUktKWDM5ZEVlUExIeU90RnVqVkRiWHhNWlhl?=
 =?utf-8?B?WStVT2w5VjMxTWlncDNDa01ReVJ2bkRXdHF3TUtpQ2RtalFsdGZTYmpFaUpy?=
 =?utf-8?B?QWNCMkgwSUl3OVNGem5TRVMxeVI4bHVUM0RsckpOZzZoRm1rK1lFczh4Sk5W?=
 =?utf-8?B?djdGWlVQN1g2WUttMlRZUWJzZHdjWVJKS3B6ZDE0a05COWdsaVlWRmtCSEw5?=
 =?utf-8?B?ajJjOTYyZjVVSkNMUzh0SjF6bEVqQUhpTlZRaTBuckpXdlJMYVFCNXVLaEJr?=
 =?utf-8?B?RnAyT1ZMNEhFY1JCSEplK3RsdzQxVVdDdTFoNStWWG5BaDNwNllQMzE2MW15?=
 =?utf-8?B?R25xMDRtN2VYM0xtUGRsNnA3bytzWklHb0VKMnFsUi9sUy81cExVdzVic2x3?=
 =?utf-8?B?NDk2NHpZdDhZbSsyWm91MnhoMWV1dGliajU0V3NtV1pRQk1zT2ZIR0tna1Ni?=
 =?utf-8?B?aUFZSXFzVE5iTGE0TnIxR2NER292QkhsNTZQQ21QRkpJK0lBK1FQb1VSckxu?=
 =?utf-8?B?b1JtM3FOQ0QxenFqN2ZvWDRSbUNPdkZMbTQ0Vyt1b29YNVd2RlIrRUxnOGhx?=
 =?utf-8?B?WEpBTmJKQW5EYThwaDJ0anB5eTROUks4VlErdEpETEc3K0Y0SUdUUHBhaUF5?=
 =?utf-8?B?OHduYTJKaG5EYzRhOW5aRWx0RjZ0dTdsZGxVbVRlSUs5ZTJGTW9qZGpodWN2?=
 =?utf-8?B?T0ZsaXM1ZVlFTTJzN3JBZ28zTy9nOFU2NEdlcjNYYWZZYXNuWWhHOTFXZmhM?=
 =?utf-8?B?N01NNTZpcEpsZkc0WmI2cnBoUCswaWZyTlJJaWZrKzB0aUpOMmxmeTlmS053?=
 =?utf-8?B?T1UyQUVWTjhTQmhmZmNrV0lPU0NDTDVyd2lITUV6QVVYdUZ0TS9XS3NHdGRY?=
 =?utf-8?B?b1ppWFNpdi9TYjNEalorOHJ3SHZ1TnZEU0NQK1ZFOE5uSnBoaS9TRWFZbE0w?=
 =?utf-8?B?eXFnZU5sTDgwTGY5VksrMk1hZm9STmJyNittZ3l4aytQSlByaGliMUFjYklq?=
 =?utf-8?B?WnZ6WFRBMHJld0d5VmRyenRjeE5oT3VUSk9DN0kyM1JoTVl4b25USFB4TElz?=
 =?utf-8?B?Vm1NWklKSkZFd2xVcWU4TUl6ZVFJVnpUU2hEWVJNQWpKL3B1ZUkvbUtpZC9O?=
 =?utf-8?B?L1FaQklmWE1BNnBQVEVUYzEwYWQwSVJFMjJmZGpvMmlqdlpCaEswUjBSb2Vm?=
 =?utf-8?B?WUZQTTZmT1NzVUlDU1MzME4rL0V5UnVRWCtUT3QxVlE1QTRpYWp1dGl0cy9L?=
 =?utf-8?B?eEYwZkJic0RzU1hqdWVTbVRDYnU0TmI2WDBOZ2VBbGRCVUpHWWhUNzVuWEpz?=
 =?utf-8?B?OElTZU9XMTNQUVJ6QmNzekRteFgyd3ZyTjI0ZWlwTzE3Ulg0Vzg4SzZBM2Nj?=
 =?utf-8?B?ZnhEajljQnl3Q2REZXQzMkdiUVB2dk1ueTdkOElpTHR1bFFBQUFXN1M5Vk9r?=
 =?utf-8?B?aUFtWWQ3alAxWHhQMm5VeWEyWGZRSE0zSnBoQmhXVkJIcDV2SVB6U2NpWllG?=
 =?utf-8?Q?CS1uq0EG8CRngZ9I=3D?=
X-Exchange-RoutingPolicyChecked: MmJ7hcSP4vnx/z01JlY4rIUm9UK9vVce6idt3C85RjjZ7SnJsFa/sDCPtHtqB/0WdkgufufD7tA35uJkCvBKC8S+zc5q8GimA6Cm5rMFI2QRKcTWbl9KH/Jn8f0W2I41rYFxkJa2kbDkotvNfHWqLNkGMeQGgBm/BoET+v5EfwQZAoRtmbjnjzbLkGDaz6CScZQt0+E8XlER1ciAZ3rdNRTiaN/GhjepfBhQsjdld0Ck8PKFm5268HpLeu9ZnCNzQhhrhlC9h36/2AYRnybv2sW01CQAjJviSbg0frlHS1yflG+ZwJ/SLwU5Q4QMTG8rvUF8QdhnPv3IjMKNribi9g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 77dbde80-24b3-44b4-aead-08df57d242a6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:01:08.4638 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0eDh6Pnah5YkuiBtVEi63EJfXIlIVetYg2XSFA//i6c5fsX1Qt99IoO4qox63LobF4K4ORZf2TN7fhJiw7Uzi206uNxqLvKP4m48yYVqwyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8377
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-10 at 13:19:06 +0100, Sebastian Brzezinka wrote:
> drmtest.h included igt_macros.h only so that existing users of
> ARRAY_SIZE() kept working. drmtest.h itself does not use the macro,
> so having it pull in the header is an unnecessary dependency.
> 
> Add an explicit #include "igt_macros.h" to every file that uses
> ARRAY_SIZE() and drop the include from drmtest.h
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>

Thanks
Krzysztof
