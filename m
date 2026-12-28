Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1265606A68D
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2534P94
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60C5310E31A;
	Mon, 28 Dec 2026 14:25:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 113F610E64C
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798467783; x=1830003783;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=MpTgCVJdzG8sUyxIcNSbBcAiXDUAhY8yQyRQSiyyq0g=;
 b=Q2534P940ZZHbY7pnUlkueKw/y8W1tCZasqP/3WDjvniG3ujltpf/V9Y
 BQr5OAwEoHCK52CH2p8aAT6G1TsopbfTEHIQ0+FUhDcMo6PlHfE0+a6CK
 uSd7usz0RzDfVL+J/qBNF5C9Wwoa5DH7olVErwfOepXeermQYfcotOXqA
 6/RNfkWMmY6RHS3c9ENM0M0FxWeaQC+BvGgS2ZD/SYdwup8qJZ/WAoXE6
 XTiQix8cZed69/EPJneLN8YxUDIAFBuGUTy/R9P0loCqahsSTk3Wj93B2
 U+ZzrXfGQ0MRwL82g9bAF0hFyAxa3ODjT8mh/qPQ6t/WdNF/VbMIbvF7l A==;
X-CSE-ConnectionGUID: yZWe6M72Qii/1Bwxpqa1lw==
X-CSE-MsgGUID: 9Adm8hT3Sgur6k+l0VRAQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="2153551"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="2153551"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:22:49 -0800
X-CSE-ConnectionGUID: T6eNvEArSHG1z8im2l84cw==
X-CSE-MsgGUID: UeY4yYTrQk2cUGXxZe8B9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20522097"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:22:43 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:22:41 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:22:41 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.30)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:22:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v5hzUACvAu1qjfKmfme8CMRu1y5V3LI8gu61Q72JtQrThXzCmP65zVp7XtGKIBD6cnMH5qyo/yQYRUrjXDW9h4rOvMLw821tQht5BOJxab5eNnSOVlCgYLLykTmGG/BaS/bSZL12kE7bEM2RMpUxh4CR8PNOYzV7iv9t+rAfrwJT0UzRfTiqNb/uSusK51kZMHLSprbukz5PS0zT+7Ab/lFB8Sh4UXfC/yqeYp5u1WEv3NNqDj6sk4stM+d5FfjMuO4eHBRg0OpBjENp8Wzlt9M3dHmo/HCtjZcurv4DX3gIE8KPvoUa3Im+31uT52/SLGYhUuDHrZCSguolPUoM+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RAWLuQCz5H3zNxB+2IlSMn4qZ3uiBcPVcvdxglZDrW4=;
 b=VN1UMt02h6lR1NEiZQPmCud6h3HQG7HCuwfytLZMP35np478Qu6BCLXDk8Qb2ZpEnPwiyCNGmhItcecD04j0brAu8AB+VfHonxKN8ZFUzYCw0j/2C3g6SBgQ+2QCbnjg+QUdoCeFq0tnch3A1B6M9j845jHpLmipquSGWOOclAhg++txW/Q52H5e/AbPe5EShkuoqsK7b0CPnm456rTsNwrbD2EQgkwyuvx3e4tzmHa8NrKeU88tRyZ0H7+/U2ojxtc3GxgV5qWxAbPLJaN5GhAjPjuT8T1silWDJ+F4bYUK15VtysXUv3RBx+PWiBS+zGLVTEkGewYomVDHH48jwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPF1FF629472.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::818) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:22:38 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:22:38 +0000
Date: Mon, 28 Dec 2026 15:22:34 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 1/9] lib/igt_sysfs_choice: Increase limits to fit
 many VGPU profiles
Message-ID: <20261228142234.u2pbatp6utv2gzky@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-2-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-2-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: LO4P265CA0321.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:390::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPF1FF629472:EE_
X-MS-Office365-Filtering-Correlation-Id: fd8b5a71-e7e4-4e3f-b97f-08df64ee066d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261026121527099003|261021130227099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022115727099003|261022113327099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: GIHQJfeP7GorE/xkpDXhciGBTAKXsN8lq0woPZ1IqFAg0Tc6ab0CGjF8Z0bTLb4egNKxV3GEqlVzcN0IGOyy27ONiBFxHExQh4ozevLfGNGpdyvcNobB11t+4UTO6L0U9sto5FPhUx/b1iP+T1OQy1xDj+CUvyQr9TUvcRpaLaE7wxuhV+inDPUtQxIuP6QEGUVWvtrCIRBC0HmxIz9+ABjm3IkmN33bGkagF+A8STlWeM4hTZS+E/GgoOZ9hPZ9lGO09WxM9nPNbCILrF5SKexdzKqGk2GJWjGRjboV4KQCeWJ8ZBxCzbdx333+NPF5ExROzC+HUfYTPfjOGDfBGwZPbvRNVKsWx6WXmGc3PpPVOx+Ez45C9GvT8BosaaUFGSe8r5qoeawoeCGYGAZcJ8daz6mqBwZeyYJO0ABnMUVsC+VmMjAifFoT9lQzeJtMqkoAQXqxtoNLcCELVhDqo9fPbS7sHzVVj/iGwtoThVvTlVIGhsPGtc8BY/bi0g6aGQQmo89AhsV3TAp4Kuu7DkdouvFYFAvA+u9EGDpi6YqFR7oQXnS1OSQ3InholkUmbrIRmuX9pYBxWJJxAnVlil4MTRHlv2dyKE4U2NLmz386Yck5/WTyz27n2apGCUBJBCRSKxdictc8M+WXMPJ0/Q8XRA6TeKL4lvk7jDh7Bcw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021130227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022115727099003)(261022113327099003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjBmcTVYRUR2ZmRsVnJ0VkxrOHBtN0pPSGNlVVlGbkFMNGFPallFZ2lxYk9s?=
 =?utf-8?B?RnZicStGTG9PMlkyQUdTTDhSTU5GL3gxQU44cWIrK0pUbXBqMUFiRWxOVS92?=
 =?utf-8?B?bGU3dG8zVFZmb0VacmgycHd1THI4ZHFzNlBLMGpoaXBqam9wOExTZjNVMlVD?=
 =?utf-8?B?UWVFaGlKMEZPcnZqN29kY0hIWlI0Z0d1L2ZlMEx6N29FOWEzV1BVRVJBV0Rn?=
 =?utf-8?B?WlUxSWRRcGlYMEJEd3d0SVQyb05Ma3llVTZNTjQ2YVBzL3owNTM5bFJhbngv?=
 =?utf-8?B?ZFdzTEpuZjkxUkthV09hVnJBNzhIUkwzaFVPRE5TOGN1M3g3RjQ3UGhiNTRW?=
 =?utf-8?B?QmpZU0hTN0M1VXYxNnpzV3RxSk90cEV5SWdjbjFPK0lIcmZJTXg0MWRJZGxu?=
 =?utf-8?B?RnRwNmlEcDVDZWJQdWdiWFk5RE90aC9PaXVwQkFTT1VOQWZKYkpSU1NXZFpi?=
 =?utf-8?B?b2ZPRnVPRG84UldXL0kxbXNzZDBIdUhBZXZOcEpzall1UWg5UUV4L2FJZG5X?=
 =?utf-8?B?R0lWL3dDOEs1SVFTRi9Eb2ExRnd4a0JsQStEWitxSTVFeUxvLy9QcytCY2Fx?=
 =?utf-8?B?VTU4SHVjR0taRHcrQzVHSUU0cGtLdlYxZ0hOSGRYc3cxMGY2QlBYcXZZZXFS?=
 =?utf-8?B?ekkzWWI1c0JSRGZJSFB2WTc0eTMraklvbWdqcFNtVWFsNy9USTgyc2xIem9m?=
 =?utf-8?B?bUhNUmJCOFBYOVIzYWRHSUR6R242bVJ5VUE0L0E0cGE2MDdZcWJtMWJwNmN3?=
 =?utf-8?B?djRGak5sNEErc2lNZXd3eG8vM043aXJTWHhqOHh6MGdzTXk2bUZmSmQ0dENT?=
 =?utf-8?B?WU40MGFBWmdXSGVjTlR5QVlUZUNjKytzb1VoYU5qaDc3RytwcGM1aGt1TVo3?=
 =?utf-8?B?ZlpyOUJKMXJyeFZzZEZOMHNxaStCVWcxZzdEWU8wazRkOVlMNHVPNFNDSDhH?=
 =?utf-8?B?dzJneXNFd1dxNVBSWFFYSkt0UjJiVGZXZzBndXVGVnFzSzFhdGlBNjRHeXNu?=
 =?utf-8?B?RkFqUUFzQ2h6YjMraWY2dWx4VEI5YlFEQ1VGL2xmbUc3R2RrSFNNTGpTak1U?=
 =?utf-8?B?ZWlkQWpmV0dVUFRJTjFuZ1h5ekNLdmRvMnZCc1BqTGFoaE1NNFJ1M2c3cDBq?=
 =?utf-8?B?NkNaWU5OSE0zVDE1dXdVYXN0b2NYamRNYS94NERtcVlKRWl0dFYvTS8zbjVm?=
 =?utf-8?B?d2JhTjFDL3MxNmZsQnBJQU8xaXF4QzBnSkRuRVRxK3lreStLN2pRWFVRTlll?=
 =?utf-8?B?c3hYV3RvMmhCYkt1dG82cXlKQXBXVVAwT2FzTXRpM252MWlLU2h2VGs1VW9U?=
 =?utf-8?B?S2QzMHlocXcydFNuL2x3N0RmUHpCRkxmeVJ0SlE2dDg1NUh4Sm01aEw3RHND?=
 =?utf-8?B?cnZNTTRIZFZ2czE3bFA5N3p3MnFDYmQvbzRjS2ltS2RQZkYxMGkweWkya3E1?=
 =?utf-8?B?eHNtSW9lRzVTVDZwRkZNWnZjOVFCSDByaW5VWFdiS0xYZW80Y0s5TGgyZHFq?=
 =?utf-8?B?emhUVDNPQTJ4bVgvcm5RUGJlUDZBSENIVXRsSkt4Y0hlY3BHSjJXRVBGMFN2?=
 =?utf-8?B?RDJlWks0SWxITXJCN0tGTXphaTVROHN0L0FSYXNFaHh1cFJ3a3NmN25RV0Ja?=
 =?utf-8?B?a0VjTk9BV0pDdDBZQVF6QXZ6SHJGT0FFd0M3RDA5WGtWZjdhNHRucFJWM1BC?=
 =?utf-8?B?RENkeWErVlIxdDA0MWRIYzF2ZVdtc05zNkNLNG84UWFrR2ozdWRWWGFuY0hC?=
 =?utf-8?B?cTBUblZwd3ZaY3ZER1M0WTRuYjd6ZWFMWGpGdlBoWGxPb2JEYS9UOGl0alFq?=
 =?utf-8?B?enk2S3RpTWtjK0x2UmVSOUNPVm9kNkNFWE10N25FdzhyTE80NnE3VEpEWGdh?=
 =?utf-8?B?cjQwMGxMMzdpRE9vL2FrYmdwd20wamRuOEFSaHY3RGJ5SGsreGtodVhHZGxV?=
 =?utf-8?B?QnBiNjBxb3N3RTBtRUpidjhrMlRSK0N6MVdPQXdWa0xsYWh2Y3J0QkVIQktE?=
 =?utf-8?B?OURjOUlhSVg5V0RvNEdVVDZ1MkZPeVdPMjA3T1dWVHJONzhDQjZkTjhVV0pL?=
 =?utf-8?B?MXhELzRENGVITlo2RjQ3WFZoNjRqbW5IMnVsSlEvVEVXeTdFNDN4eDMvR1VB?=
 =?utf-8?B?cFRkMlJ4YVgyQ3lNL2ZpaFMwaWRtK3NtdGRoVFBodHlmYjZXa2VHZFYzTnVo?=
 =?utf-8?B?cW5EeVkxZU5VZG9paVpTNTFKVFE3NkdUSlA1ZXJ2MVRrOHMyN3NtQ2hkRWkr?=
 =?utf-8?B?WnJKOW1jQ0RJQ1V0eGZFRjVISlRPUDlHS2RZK3ZPMzNyZjBRRGkzL0xPNGtQ?=
 =?utf-8?B?UmljaW5WT0daS0luMlNMSWZsOVlYWlhNODBTU0hqbEFFaDB2ZnZaMmxFTkJT?=
 =?utf-8?Q?+PKQPFh5w4QYD4+Y=3D?=
X-Exchange-RoutingPolicyChecked: E+8ES2b+6DhdCGXPLRPZeKpneapNquQN0fQzcV4H5GFxOrjKUYEPCpv0KQipCWM/47nNt9cLmJ+3RJIX13uS+Snk7KcHrLXInx3NTz0YNy8YDU1bJViactqN/ByyujkHemcaVhYYli//T/QjbHUaOABU5UDU8ohBiOaEaWSLpEBI7hcu9rt7h8d5izydb9J+49gjDx/6+p0EgXYWPA0HqzRLsSepU+Jcj2z8l12GNmR4BHXDvmDnszt007EnTN13ymJZ72JqnN4j0/RT2hLhV2WYP9aBNM47OfSMAXZjrAE6cCfP3gEM+WUJqdWR+DTQR0GmobSsn3k+kLbUUzJX9Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: fd8b5a71-e7e4-4e3f-b97f-08df64ee066d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:22:38.3825 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yOSDKbCqsQhoLv/laK1vqxUNMZOGunZXZOFIM6OYnAivYwWU07vIsg+ab+kd5ddBp3QD6ABkbHnNrpzA1IzBtYsIBVJvg4coipXb+6EJ8CE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1FF629472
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:26 +0100]:
> The Xe PF provisioning_mode attribute lists the "auto" and "custom"
> modes and all imported VGPU profiles, up to 64 of them, with names up
> to 15 characters long. That doesn't fit in the former limits of 256
> characters and 16 tokens. Increase them to cover the maximum case.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  lib/igt_sysfs_choice.c | 3 ---
>  lib/igt_sysfs_choice.h | 8 ++++++--
>  2 files changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/lib/igt_sysfs_choice.c b/lib/igt_sysfs_choice.c
> index 5ce2a2b70..a0d629c8a 100644
> --- a/lib/igt_sysfs_choice.c
> +++ b/lib/igt_sysfs_choice.c
> @@ -8,9 +8,6 @@
>  #include "igt_core.h"
>  #include "igt_sysfs.h"
>  
> -#define IGT_SYSFS_CHOICE_MAX_LEN 256
> -#define IGT_SYSFS_CHOICE_MAX_TOKENS 16
> -
>  /**
>   * igt_sysfs_choice_parse() - parse sysfs enumerated choice buffer
>   * @buf: NUL-terminated buffer with sysfs contents
> diff --git a/lib/igt_sysfs_choice.h b/lib/igt_sysfs_choice.h
> index b354c774a..f40af5ba3 100644
> --- a/lib/igt_sysfs_choice.h
> +++ b/lib/igt_sysfs_choice.h
> @@ -8,8 +8,12 @@
>  #include <stddef.h>
>  #include <stdbool.h>
>  
> -#define IGT_SYSFS_CHOICE_MAX_LEN    256
> -#define IGT_SYSFS_CHOICE_MAX_TOKENS 16
> +/*
> + * Large enough for the modes list of the Xe PF with the maximum of 64 VGPU
> + * profiles, each with up to 15 characters long name, besides "auto" and "custom".
> + */
> +#define IGT_SYSFS_CHOICE_MAX_LEN    2048
> +#define IGT_SYSFS_CHOICE_MAX_TOKENS 72
>  
>  /**
>   * struct igt_sysfs_choice - parsed sysfs enumerated choice attribute
> -- 
> 2.53.0

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> 

-- 
