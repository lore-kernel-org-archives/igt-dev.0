Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50036606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFscDvXl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0590A10E31A;
	Mon, 28 Dec 2026 14:22:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4243B10EF04
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:21:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798467709; x=1830003709;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=TeuNS1+95J9YX8UMrgLTrYn7+F1TKuk9Fb3bg1UbHYU=;
 b=GFscDvXlor8kMSn4ZIOi1q5A6+W4XsI/u3Aj72YjuOfdAEBiwHOw5ccz
 VyyPCOPH5is0MSYkNTfSDRGWdXwaAtidc6FmEqPooxcgCbYxduE42on1M
 8HDkdfJkQX2LxyzarSrMyv+OdhaQdnTe/6yWWzPGmnZ8TMGrbU73HNVyN
 MyE1smYmznF18ma+Y6cPwkubzO7U59xgOaXFHrNHAclmNR5TIA7BcAerV
 YeCxi5e7usITJBQ4ZsbQvpqI30MGS2T5S677RvSnroIO4vBe54IsTC/ZJ
 IsLgF3rM52B9FrG/XC1VXTfrmU0HqdRuNmfFCNbEGU04kRry9s+WM3MnF w==;
X-CSE-ConnectionGUID: 61vE3nFiT9mTcWVk9ZLYYw==
X-CSE-MsgGUID: vOWOa8PpSku126K962Fjxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="2153448"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="2153448"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:21:31 -0800
X-CSE-ConnectionGUID: pGn/oUh7QLqWMP7/MvdXHA==
X-CSE-MsgGUID: LQMS8XmaR6yDV2oBsbonFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20521928"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:21:30 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:21:30 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:21:30 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.54) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:21:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OhhPpl1wssfj2rqIzJCPxDIU11jnezX46PH3QcO9VWzqcMZDchkEn2LTgfFs0ZIwscmkQo8gJ6ldiSYLi1e56c0z+tdFKl/yqgFLiwMstC4+fZWkr9G4etisVldrX9voX69YBQ5yFNNq201W4tuZWgQkmjapnYEkeGtwO9o4cHwQJbOwazvv5QeCRmo32lLpd5naNhvhz1IASq+MmsASLmmA69gCsKIEBtVKrsmgfgBiIzn/ZLBcIUCRypvkmu0XNaN+UFQ3uGrPLJKL5v3/QzMjIv90gupp4pJPADNdExPiMaUuujQDWf73SQiwMVTz0MLCawxzK1pqrDsY8x1QgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZdHLMr6777dPdif/W3RKyD2nvoCdmzfsGjjXx0LJFaA=;
 b=piWB1I8rfJ+AEQvmaXoIBO+DRqwEuCrEFHQfxfgQfcTMdMPo63l27F+W6m8mIK5hfM0aApZCeFB6BG7a+3KlfTw2swEVv2ZGWovq2KqswYWRP5Svisjcj7h5CyBswYOctwQq/onrz0oN+1ZwmpjQOdx4J8UnbZVA0QaxnNHLmt8zJtjag89dtHfOLYDcR9Lpwg7SDEFTkBDA2el2mfgrNZJy5Do6f00ZyuVI8Jpz6ezA4JHDZc3qAUPi+nbCUOck0Zexi2axSJS6G3HmfH3f2ufV3aICVTzxxi5cl/myGR30x2Ae8gbqJFbeZl9l3RJ7MTPn/OrB+eyDkL6fLwxMRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA1PR11MB8150.namprd11.prod.outlook.com (2603:10b6:208:44c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:21:24 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:21:23 +0000
Date: Mon, 28 Dec 2026 15:21:20 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 3/9] lib/xe/xe_sriov_vgpu_profiles: Add PF VGPU
 profiles debugfs helpers
Message-ID: <20261228142120.ighei7a42cemqb53@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-4-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-4-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: DU2PR04CA0054.eurprd04.prod.outlook.com
 (2603:10a6:10:234::29) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA1PR11MB8150:EE_
X-MS-Office365-Filtering-Correlation-Id: 38d1dc5a-1c55-499d-8425-08df64edd9f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|261026121527099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: rc5Iz9DPhqW542Jn92OSoPGDeyvFSoMn3n21aUuGqBV2imB+G3iuj/YMxB5Uv5J/FiE6IsRNcyACD4ZBhep2OhqR7EYvhhrEveu+LTHUhwIVj9s2vWg9ee1bC4w3wfmUtyKVaz+qBjvIp/B+unp91Yq5JeTwA2XbmBmtpnzSOSU464RCqaop/0Gdnq1xYcKwh6PwTfRgUW5a5QjdDI+zKFU/1PhIrwNZ6OypjGXiTxNFdO0YOlw/XJ5QMnZp3Hb/xHEPP+TW+j+XhTWz/gzwZRfBIwYbLx4URT/efz7BB97vdISUEr3+XEeqifO238woX/I/5NDVDkIy0XWgr3aI25/VawqDZc5P9MxdvdBHCiLZxff+OXN7Qp7LkXClIAtboUyXv19seFgfe6mgzyMJ8rysDQ71vRX2brpRTVO3UazexkYfjoVyZ8YM/ZAz22hEXdXxbGljhWdDi/UUZDAz+Yv/AQjUJncE8lyV3Gd+003OP53+NEk5gTvJr1xQuJqRXGlrYn3ITqyol41w5CRW+LXRTEF/ppLbHdJ84PqLvnQ2b3xR1huhDGqX0BKRsYcgL3K//miiCCqC0hlGU/Gkw0xZZTbNvqGXbiNpcsnFJbkEOkJio4J40lWw2wfrzH74A6MdFjK2VOGscd+nECrJbMM2Ko1v6q5p8a04Pqkx6nc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dUc4cGFBcnhmTmdZdStTejl5Z0lpeU5zVmxZSnpnQVlpRGNIMTVPWitFMFdw?=
 =?utf-8?B?WmZwdEhlMUNMV1lMaUtxUW12Y2x1SWFCT1Z6MEp6akMraUZodlhyclMyWE9X?=
 =?utf-8?B?ZEdvc0xxaFlSZEU1L1BjU0ZDTlZ5Mm82THpxa2tOM1dxOTk4bmNsV2ZVdUVP?=
 =?utf-8?B?cGdHdGY3MWRCczR5T3gwZW9qdkJKdWdkNTdUTy9teWZ0Y1lLMjVSSm9DZDNU?=
 =?utf-8?B?T1hCV0FxTWdudEVFaFBqaFZvR3FObWZLKzAxelF1NlN5bldMVEU2UjFVMlV2?=
 =?utf-8?B?T2hjR1NaT3JEeFVUWGJVZ1BEcUtGamM2am0yTis0eUd2OGxUWTI3ZFRzTUJB?=
 =?utf-8?B?VG1HdENVRFpZRzdzTVJ2d0picFQ5NHVDbjR1YnlpTUVETisxcE10aHhTMW1J?=
 =?utf-8?B?TzVjS0UzaTNoYjhNR09wQ2t3bythTUpCYWx5WE0waUx6QUhzZnlNL2daVUVD?=
 =?utf-8?B?dWUwVCtyb29jYXlpdkZEUDYyQkRzdmZUaVh1c0VCTnFyZHNzaXBQQVF1OG9L?=
 =?utf-8?B?NTFxam9nVlF3d0ZNWDk1aDM4dHV0c0ltM2ptWG41RTlOYW5HWjF1Q3prRDNX?=
 =?utf-8?B?akpLQ3FEWm8vbmc1WUlBWldSak5FVU5oVEpRRGJxUGZkN0tPendYak5Nb0xJ?=
 =?utf-8?B?T2NEaXRGNWtkNm5UVURCbW9VenhoN3ZRVGQ2S25OSXlUbWJERHNKMWpReTZR?=
 =?utf-8?B?UU4xODIvYmNLNVFVTldEZDRsWE13VmR2WS9mRnRiUnpaZ3g3OEVGcFpJc0Zt?=
 =?utf-8?B?a3A4akpYbitKanZCNWtKM2pnUnpwd2lWWHpjOGVVMlk4aUx4UEI0NDBQTmpJ?=
 =?utf-8?B?NHhCUXBYSzZUdUx6cmUvb1FKRDFPSjZXTkY1UmpOSkVFWlpBWmU1YjdoRFhS?=
 =?utf-8?B?R2dSNzIycXRXVVNXVmdVS0YyUmtzQ3hTMm4wdEpXTjFaQWVnbzNIYkY1cmZP?=
 =?utf-8?B?NmhyTEhRSW8xclMwRUFSb1FkMlpKcmNpZFZUZUMzVThkcTVCaElMQWlKVEZR?=
 =?utf-8?B?aUV0QVhDUE5IL3ROUzU5R1FEVm5ySVdKdFh3WWlad1BnVEVVK3E3Wi9wY3pl?=
 =?utf-8?B?QWswRUlnN1c4eFlNL2drTDhtVUsrT3g4VkpCZzRFdGJqTzdZdnVYVFFDNnhM?=
 =?utf-8?B?QlJ6MElKcFlXc0M5WVRtWHhoeWZPZnZnNHdwWEpja0tGQXA0Q1R2U2JpSXRk?=
 =?utf-8?B?WGlGckNGTk9HdkZzWXp6WWt6ZjRyZVhadUh0VDFzSExIYWxQbStnckpIMWF0?=
 =?utf-8?B?bjZ6cDNjVDdYMThQUjQ5SjBid0xSUHFxaGdXSHhScm9BNkFOckJzSGpXZmxL?=
 =?utf-8?B?ZVNtL0I0VU0ycTdHTmU5cEJNa0ZCVDlaU1lvM2YrVlR6SlFBRSsxeWY2cHBD?=
 =?utf-8?B?MXJRZHFoanhJQW5NMDVMVWNjVGM4RjYycEloRW9uVXV1UjlrdE93V2Irb1lz?=
 =?utf-8?B?RThKZGsvRGRpWkNkMmNrZDRDSUNtejBoN0VVYXhrd1pmejVFdjE0VkxvZUd3?=
 =?utf-8?B?OVlZNWtEWjRBTjlMODd3MEZKMnhhTEQ0U3hpd2FQaTZXZ1laR1pObVBQVzZN?=
 =?utf-8?B?M0tsR1dXRzkycjEzcHA1SzZyNEo2bTVZaWZyRTJwUDVLY1pHQkRjTEdNMW1y?=
 =?utf-8?B?NUdtVlBJaXd2N3UxTlc1T3plMy94K21lSHhIOFpUMkdNVUpSUi83VFB1c0Rw?=
 =?utf-8?B?Nnhydk9EM2E1eUFxSFRyQ25aTHc1OG80ZmRidVhoMC9OemxVdk95bkxqcU5u?=
 =?utf-8?B?ZGhQSm9LVnhBNFpQS2hOVUxVTkYxOGZwWUpQMTByQXhGTnFVLytqNGhiR0Z1?=
 =?utf-8?B?MiszMkxnSkx2d2o2TUNoRDUrY2ZrbzVaWHhvSWp2TVNMSGFDS0x5SUsrY2JU?=
 =?utf-8?B?aVdVUFJhNjhWVDM4QnNmdWhHanJkb25nNUE4MUUrd2F3bHhwclFNWXowM1lR?=
 =?utf-8?B?NzcvaGZ0VUhlRzJCZXdoS0lndmE1dTdqaHFjbzEwNDBPaTFXSUUzMit1aklt?=
 =?utf-8?B?QkhPZGRjTHVOUlQzcWFWQ3RiRFhqOHNLSCtkV2ZGZk4yeWlIaUp6QjdFeVc3?=
 =?utf-8?B?N2gyN2FrN3E3aUc2VEwrc092dm5aN0M5UzZhSnVjUzU2cEozV2UwSVJoNm9i?=
 =?utf-8?B?cUo5QUZma3lmS2RaK0ZYcnRJckpWSFFCMmkrVzBpdTFKa3VOOFFKeGkycWkx?=
 =?utf-8?B?enY4aThmdjg5VURSNXpwTjBQbS9vd2ZnUXlQVVJ2TENRNWFIZnM2anlHZkJ2?=
 =?utf-8?B?dWVZSVpKQUtFeXBhOHBXalZLNWlrVUpkR01Qck9rV0UvbklOTmVXckVKeEkz?=
 =?utf-8?B?c0dPMHNBU1RFUklDbW91eWQ1QjlOTkxHeW9LNmtsbzRtUlQzc0tqSmJONE5Q?=
 =?utf-8?Q?YbcqzxLFXuUKnsAY=3D?=
X-Exchange-RoutingPolicyChecked: b3jqkjajRdOIdUUTsY77pHIA5wpYNvVW1f3jQVeob4U1xAM7fhGiFv3zrfVjQ82Aj1hWUGzWXEq90K3BIuXc80adww2F7EJi5TzeckVT3gpiY9YrS8iRDj/ic+ci5kg2eIMJResC5I8Mt0ytrpWslykw3uFm8bxBomBBI6pmWSAeM/hqZjGqbH+rdKfskcuALBCv/nNQkRZElaxVfsQJFIRl0vC/GOTQ+0Z1w0L6LXGoJa6yZ/nYxT4JKweWksQ8GOpQIegURVlFdsRnoL9oKHnTxBho0OzZxlrB/mmhvKrjoK+/vesLWEEGUJMJOyM17dGWcX+MpXwPEayd9IWNag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 38d1dc5a-1c55-499d-8425-08df64edd9f1
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:21:23.7788 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qiicN8JB1bN9TvqoFGc7EjnJaDm5WdPTFNb/ZyGvxvMbtsmNChkryW4i1w2sGyOY8Judq82ZMOHsIXBiAilp6SeGc3jVL6sPTAHWVKW+OD4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8150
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:28 +0100]:
> Add helpers for the Xe PF debugfs attributes related to VGPU profiles:
> 
>  - sriov/profiles_import: write-only, the blob is imported once the
>    last reference to the file is closed and the result is reported by
>    close(), so the import helpers report the first error from open(),
>    write() or close(). Opening with O_TRUNC replaces all profiles,
>    which is exposed as the @replace flag, and an empty replace deletes
>    them all.
>  - sriov/profiles_info: details about available profiles, with a helper
>    to get the number of profiles.
>  - sriov/provisioning_mode: list of available modes (auto, custom and
>    VGPU profile names) with the active one selected, plus helpers to
>    select a mode or enable a VGPU profile.
> 
> The helpers come in the usual flavors: '__' variants that return
> -errno, and throwing variants that assert.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  lib/meson.build                 |   1 +
>  lib/xe/xe_sriov_vgpu_profiles.c | 289 ++++++++++++++++++++++++++++++++
>  lib/xe/xe_sriov_vgpu_profiles.h |  38 +++++
>  3 files changed, 328 insertions(+)
>  create mode 100644 lib/xe/xe_sriov_vgpu_profiles.c
>  create mode 100644 lib/xe/xe_sriov_vgpu_profiles.h
> 
> diff --git a/lib/meson.build b/lib/meson.build
> index f041908d8..dabf7dfdb 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -141,6 +141,7 @@ lib_sources = [
>  	'xe/xe_sriov_debugfs.c',
>  	'xe/xe_sriov_provisioning.c',
>  	'xe/xe_sriov_vgpu_blob.c',
> +	'xe/xe_sriov_vgpu_profiles.c',
>  	'xe/xe_util.c',
>  	'xe/xe_wa.c',
>  
> diff --git a/lib/xe/xe_sriov_vgpu_profiles.c b/lib/xe/xe_sriov_vgpu_profiles.c
> new file mode 100644
> index 000000000..b577946f9
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_profiles.c
> @@ -0,0 +1,289 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <errno.h>
> +#include <fcntl.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include "igt_core.h"
> +#include "igt_debugfs.h"
> +#include "igt_sysfs.h"
> +#include "igt_sysfs_choice.h"
> +#include "xe/xe_sriov_vgpu_blob.h"
> +#include "xe/xe_sriov_vgpu_profiles.h"
> +
> +/**
> + * SECTION:xe_sriov_vgpu_profiles
> + * @short_description: PF VGPU profiles debugfs helpers
> + * @title: Xe SR-IOV VGPU profiles
> + * @include: xe/xe_sriov_vgpu_profiles.h
> + *
> + * Helpers for the Xe PF debugfs attributes used to import VGPU profiles
> + * (sriov/profiles_import), list them (sriov/profiles_info) and to select
> + * the provisioning mode or the VGPU profile (sriov/provisioning_mode).
> + */
> +
> +#define PROFILES_IMPORT		"sriov/profiles_import"
> +#define PROFILES_INFO		"sriov/profiles_info"
> +#define PROVISIONING_MODE	"sriov/provisioning_mode"
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_supported - Check if PF supports VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * Return: true if all VGPU profiles debugfs attributes are available.
> + */
> +bool xe_sriov_pf_vgpu_profiles_supported(int pf)
> +{
> +	return igt_debugfs_exists(pf, PROFILES_IMPORT, O_WRONLY) &&
> +	       igt_debugfs_exists(pf, PROFILES_INFO, O_RDONLY) &&
> +	       igt_debugfs_exists(pf, PROVISIONING_MODE, O_RDWR);
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import - Import VGPU profiles from a buffer
> + * @pf: PF device file descriptor
> + * @buf: the blob
> + * @len: size of the blob in bytes
> + * @replace: replace all available profiles instead of appending
> + *
> + * The driver imports the profiles when the last reference to the open file
> + * is closed, and reports the outcome from close(), so errors from open(),
> + * write() and close() are all reported by this helper.
> + * With @replace the file is opened with O_TRUNC, and an empty @buf (with
> + * @len equal 0) deletes all available profiles.
> + *
> + * Return: 0 on success, -errno of the first failing step otherwise.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace)
> +{
> +	const char *p = buf;
> +	int dirfd, fd, ret = 0;
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +
> +	fd = openat(dirfd, PROFILES_IMPORT, O_WRONLY | (replace ? O_TRUNC : 0));
> +	close(dirfd);
> +	if (fd < 0)
> +		return -errno;
> +
> +	while (len) {
> +		ssize_t n = write(fd, p, len);
> +
> +		if (n < 0) {
> +			ret = -errno;
> +			break;
> +		}
> +		p += n;
> +		len -= n;
> +	}
> +
> +	if (close(fd) && !ret)
> +		ret = -errno;
> +
> +	return ret;
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
> + * @pf: PF device file descriptor
> + * @blob: the blob built using xe_sriov_vgpu_blob helpers
> + * @replace: replace all available profiles instead of appending
> + *
> + * See __xe_sriov_pf_vgpu_profiles_import().
> + *
> + * Return: 0 on success, -errno otherwise.
> + */
> +int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					    bool replace)
> +{
> +	return __xe_sriov_pf_vgpu_profiles_import(pf, blob->dw, xe_vgpu_blob_size(blob),
> +						  replace);
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
> + * @pf: PF device file descriptor
> + * @blob: the blob built using xe_sriov_vgpu_blob helpers
> + * @replace: replace all available profiles instead of appending
> + *
> + * A throwing version of __xe_sriov_pf_vgpu_profiles_import_blob().
> + */
> +void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					   bool replace)
> +{
> +	int ret = __xe_sriov_pf_vgpu_profiles_import_blob(pf, blob, replace);
> +
> +	igt_assert_f(!ret, "VGPU profiles import failed (%s)\n", strerror(-ret));
> +}
> +
> +/**
> + * __xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * Return: 0 on success, -errno otherwise (-EBUSY if any profile is in use).
> + */
> +int __xe_sriov_pf_vgpu_profiles_delete_all(int pf)
> +{
> +	return __xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, true);
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * A throwing version of __xe_sriov_pf_vgpu_profiles_delete_all().
> + */
> +void xe_sriov_pf_vgpu_profiles_delete_all(int pf)
> +{
> +	int ret = __xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +
> +	igt_assert_f(!ret, "Failed to delete VGPU profiles (%s)\n", strerror(-ret));
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_info - Read the VGPU profiles details
> + * @pf: PF device file descriptor
> + *
> + * Return: newly allocated text from the profiles_info attribute, which the
> + * caller must free(). Asserts on failure.
> + */
> +char *xe_sriov_pf_vgpu_profiles_info(int pf)
> +{
> +	char *info;
> +	int dirfd;
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	info = igt_sysfs_get(dirfd, PROFILES_INFO);
> +	close(dirfd);
> +	igt_assert(info);
> +
> +	return info;
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profiles_count - Get the number of available VGPU profiles
> + * @pf: PF device file descriptor
> + *
> + * Return: the number of profiles reported by profiles_info.
> + */
> +int xe_sriov_pf_vgpu_profiles_count(int pf)
> +{
> +	char *info = xe_sriov_pf_vgpu_profiles_info(pf);
> +	unsigned int count;
> +	int ret;
> +
> +	ret = sscanf(info, "Number of profiles: %u", &count);
> +	igt_assert_f(ret == 1, "Unexpected profiles_info format:\n%s\n", info);
> +	free(info);
> +
> +	return count;
> +}
> +
> +/**
> + * __xe_sriov_pf_provisioning_mode_read - Read the available provisioning modes
> + * @pf: PF device file descriptor
> + * @choice: where to store the parsed modes
> + *
> + * The modes always include "auto" and "custom", followed by names of all
> + * available VGPU profiles. The active mode is marked as selected.
> + *
> + * The result is limited by the size of &struct igt_sysfs_choice, which can
> + * hold the maximum number of VGPU profiles.
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice)
> +{
> +	int dirfd, ret;
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	ret = igt_sysfs_choice_read(dirfd, PROVISIONING_MODE, choice);
> +	close(dirfd);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_sriov_pf_provisioning_mode_active - Get the active provisioning mode
> + * @pf: PF device file descriptor
> + * @choice: storage for the parsed modes, it owns the returned string
> + *
> + * Return: name of the active mode (auto, custom or the VGPU profile name),
> + * valid as long as @choice is. Asserts on failure.
> + */
> +const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice)
> +{
> +	const char *active;
> +
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, choice), 0);
> +	active = igt_sysfs_choice_selected(choice);
> +	igt_assert(active);
> +
> +	return active;
> +}
> +
> +/**
> + * xe_sriov_pf_vgpu_profile_exists - Check if the VGPU profile is available
> + * @pf: PF device file descriptor
> + * @name: profile name
> + *
> + * Return: true if @name is listed among available provisioning modes.
> + */
> +bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name)
> +{
> +	struct igt_sysfs_choice choice;
> +
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
> +
> +	return igt_sysfs_choice_find(&choice, name) >= 0;
> +}
> +
> +/**
> + * __xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
> + * @pf: PF device file descriptor
> + * @mode: "auto", "custom" or the name of a VGPU profile
> + *
> + * Selecting a VGPU profile disables any enabled VFs (if not assigned) and
> + * enables the number of VFs defined by the profile, provisioned accordingly.
> + *
> + * Return: 0 on success, -errno otherwise.
> + */
> +int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
> +{
> +	int dirfd, ret;
> +	size_t len = strlen(mode);
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	ret = igt_sysfs_write(dirfd, PROVISIONING_MODE, mode, len);
> +	close(dirfd);
> +
> +	if (ret < 0)
> +		return ret;
> +
> +	return ret == (int)len ? 0 : -EIO;
> +}
> +
> +/**
> + * xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
> + * @pf: PF device file descriptor
> + * @mode: "auto", "custom" or the name of a VGPU profile
> + *
> + * A throwing version of __xe_sriov_pf_provisioning_mode_set().
> + */
> +void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
> +{
> +	int ret = __xe_sriov_pf_provisioning_mode_set(pf, mode);
> +
> +	igt_assert_f(!ret, "Failed to select provisioning mode '%s' (%s)\n",
> +		     mode, strerror(-ret));
> +}
> diff --git a/lib/xe/xe_sriov_vgpu_profiles.h b/lib/xe/xe_sriov_vgpu_profiles.h
> new file mode 100644
> index 000000000..adb1ac3ac
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_profiles.h
> @@ -0,0 +1,38 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __XE_SRIOV_VGPU_PROFILES_H__
> +#define __XE_SRIOV_VGPU_PROFILES_H__
> +
> +#include <stdbool.h>
> +#include <stddef.h>
> +
> +/* Provisioning modes always available, VGPU profile names are the other ones */
> +#define XE_SRIOV_PF_MODE_AUTO	"auto"
> +#define XE_SRIOV_PF_MODE_CUSTOM	"custom"
> +
> +struct igt_sysfs_choice;
> +struct xe_vgpu_blob;
> +
> +bool xe_sriov_pf_vgpu_profiles_supported(int pf);
> +
> +int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace);
> +int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					    bool replace);
> +void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> +					   bool replace);
> +int __xe_sriov_pf_vgpu_profiles_delete_all(int pf);
> +void xe_sriov_pf_vgpu_profiles_delete_all(int pf);
> +
> +char *xe_sriov_pf_vgpu_profiles_info(int pf);
> +int xe_sriov_pf_vgpu_profiles_count(int pf);
> +bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name);
> +
> +int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice);
> +const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice);
> +int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
> +void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
> +
> +#endif /* __XE_SRIOV_VGPU_PROFILES_H__ */
> -- 
> 2.53.0

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> 

-- 
