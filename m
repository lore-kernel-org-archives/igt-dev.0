Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5E5606A326
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJ7VHKZi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D821110FD4E;
	Tue, 15 Dec 2026 10:16:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98F7110E2D4
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797329575; x=1828865575;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=X9BgXha6fhWSROnDtGeLT9oaR+B9MdIHxTfOSjul0uI=;
 b=JJ7VHKZiSEWOxA8P8qeCFtzeFgyUvE+lNHZRsOauqzF4jAU4t+nVGd4S
 CKgfb2ZIpNH0ovhCEj55PRnABr3ot9xRf4eTUy/dRlikO2ccSFZPB7Bv7
 R3+mPdRCbhfcSnLty70onEt9efStUh2YRAm5y9mYbmsHEEpGzFSDyMHoP
 TEf3j0d3/Hy9B4OloOIF3lvhF+YQ6ATP+yuSL8ZuSPYTpixCZjueCo2gq
 XrKWsepf0QTKSm0LuECb8QiOmI7sBZpPgcTfTDXwJddTrghWJ7qURqjMh
 giBi5LrFayV4iEdAVlYuCB/N7S6RkiSpbyQTN5pJkBh/k+XA8dPHTftdE g==;
X-CSE-ConnectionGUID: 0AHtJTCTSyS6rHSbedGymw==
X-CSE-MsgGUID: whAw/cSkRAumBImWFkxoJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6452067"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6452067"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:12:50 -0800
X-CSE-ConnectionGUID: jKhA1vtDReGz8Z5fYfKqLw==
X-CSE-MsgGUID: UXLm4icgT9CT5HNrc2LjGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16895477"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:12:49 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:12:49 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:12:49 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.47)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:12:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pHVY+DwsFzrFiQNVCagbdHZwUbzHL+2BlKCu0GoAtUKnIPjh+r4rB2Vq1xUUn4/JROV5i1PoDMi/kICWwNHr7wwEtJLHBSNENiQ5DyHQxQH7Ka10UCtLDE5ESXfvXHlQr49TTLfzxNqGEOb0So0KOQ2jO0exgHH3fyrc84JRwCINkABeZbmHluul9j5HRmPItpXi56NclUhe/LkSx2isLFGOtxh2Ao4z6vGh1XLxxHWofbUiqN9hD17Oj2YKMPs5xdVbESymPh8WLymMEaiNV8YkPFCibvxzsUJ74BriQuz2CWA/iVjubwjj+7jfL+52HIQI7Ezpudo0fxLhec1BWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X9BgXha6fhWSROnDtGeLT9oaR+B9MdIHxTfOSjul0uI=;
 b=Epq+e0bVD9Ja9eo19e1I/CnHzjJqb9j/gI9qQ6sKau45RbMn3vnyW8AOoZ+G+N9CBP3x1SidPHL6d9J80eGmuPfHuaJrNhdm1NCiVBnH2izED6aKQw/PyB/FB57L7+Vt+xxbRJmcSumQut6f8uMTJE7aBkvdYy9EQgQDS2VJZDThhNHWVy9IU5V0aCbxCkvXkFAir3FSxiqe3j2KwHSVjL1Xt+eFx5iBplf1F1mkJeWDbnEMLRU3SJw2NptxcdqqzWdjphZWDoWxmwxcLSUCiN3J/UUMbk0P/rw4LEgNNbsLCO/yNtTjsI5QRw+BgCAYAXE/f60wmgqSyjgR7J+Q0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by DS7PR11MB6128.namprd11.prod.outlook.com (2603:10b6:8:9c::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Tue, 15 Dec 2026 10:12:46 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:12:46 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: [PATCH i-g-t v3 1/4] lib/igt_macros: Add dependency-free header and
 use it for ARRAY_SIZE
Date: Tue, 15 Dec 2026 11:12:53 +0100
Message-ID: <636629d2b7da6fde9c6de8530a1f7ff074f89367.1797328495.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797328495.git.sebastian.brzezinka@intel.com>
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR10CA0110.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:803:28::39) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|DS7PR11MB6128:EE_
X-MS-Office365-Filtering-Correlation-Id: a45e9004-b54d-4f16-4419-08df5a93f6f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261026121527099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261022113327099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0IhKkdw34PuLbR9Q2SG7tlbZwKXde0scuqkVyB5RuBYjdxqN9rpAUEyD4uCYEZa2R2kTPBcgWGKF2nFElOi+AEaUMDedDDLm8C+az+ZFeDqOBhHZAj0Yo7a9VBFzeE3HbX6aYLqtINkbkf2T6gifTnqLdRmEPDzTPpJjYAeLDvDmjYUcVr3qs2AdoJIUDAiK6A+JPSb3A2uxOqNMUUdTEM3VPP2+WE90OPlfzAXW/c5XKrOEHktMP2eX5XnPuDDliZyA9KBOzWrWCR1tnOHZZdejZ196rNiAY7IYV6aY868iEAFCN9aHvB1L9XeZHOAqlO9YBcqVrhWWcht6AJcsyqimiFaGZeo4mFXjnqwnHkKt6ct2erQLEDqrGiib3wFhipZGwW94vuKjqRa3wFGbTzLhrk3K14JHhf3q9zOdSHxhFI5Hry5IbUM4Hfwg2Bs+V9B2vOYLJz/x3PrIfO/xIx+IvsUiGaZ3+UUnZSV2650gmMvKF9BVozlG5/unidTn4/v+fAzbrs6zvZwnexko3Yx+JcQo9gHDWn36pNEWHEuvHwQxZKr92SHz8YdwSBVaq5OeHuDwR8APC/Fg4FOQSN5bt2kAYq2fH/gYcnq9TD8TzZxn+xl6ZW2a9FgUKxak3GuuKBlubwotDTzkWXe19HnphQLrfguI9Ulw8QCeHAw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q0ttYmNhbk1vOE1qVkpnNHJrTnV6YmVxeW1JdU5VbjNxRXg1QmV3L2dadHN5?=
 =?utf-8?B?TE51YWhseEp6RUQxaFhPYkVDdU9EeExjUEp6dDBIdzJSWVl6T2VuQzNTZlE3?=
 =?utf-8?B?Nlg5YUFvZy9Dd1hGNVJwSVFyVDRXeEl5VzRxVFRyK052anZSbU5oTTRVTzlh?=
 =?utf-8?B?UHhZOG9tMVd4VEVUTlNRUVB3RmEwSnZ1RWxVZXkrTFREWlRWVE5vZitQU0c4?=
 =?utf-8?B?NlJJdVJMQlRrUFNtSjRuc2NJSlV1T2hwSlNDWTI0bkl2Y2NYQ3RSZGQ5Z0FO?=
 =?utf-8?B?L3dGaHBaeUxlWThyT01KM1NHT3BRTmRqdER0SlNVT05vVWx4WjB2Y3JkVWs0?=
 =?utf-8?B?bm14VkprVDB4ajhSUTVJcUlmKzFmQXJEV092MjFJQmpmdDVHWWI1Vk5ibFBw?=
 =?utf-8?B?b3Buc3VHM3RSN3kyREZ2clRydmJpZTdnKy9icFQ5cFRVTkNMUWtJSTIzVVNm?=
 =?utf-8?B?aUZnUXlmcnZxR0VIc24zeVVIRlpKT05BVVIzRHU4ZXZ6Q3RaRTdSaW5RZXgr?=
 =?utf-8?B?UUZsSnZ1ZWtScHp1andHRStKN1dCZkJ0N01nYWZodUVUU25hVWZFVU5CZjhV?=
 =?utf-8?B?VlpGam8xalB5cEEzNjJIQ3VpM2ZuWmFzY3hmcUdjV3VFNktHSGw4QmhBcldz?=
 =?utf-8?B?dFBNdWpEZ2k4TVR4UnpsbTZtUGE5WlV3TFhhek1hZThnZzlibnFocDgxNktp?=
 =?utf-8?B?cWROMWFBNXdkelFBUTY2djNQMXdOYnJOOXBqT0E2dWVYb2JPTStkU3JMWEp6?=
 =?utf-8?B?dXY1V1BpUGtWREVxWW9iYjZoUEQ4c3JaR3Uvcm5nSFJ6cFJoOHdJRmRjNlJy?=
 =?utf-8?B?d1pQZk5qSm1oTktiaDJBL0p4ZUhOMVhnTVlZZ0FTSG1BL0diNUlCTkFDeWtG?=
 =?utf-8?B?U2JTK1pTZWZsd0hxaCtxTm80amMybTg5QSs0T0VmWVlTc0wzQ0syTkErbktB?=
 =?utf-8?B?dlNkcUNpWVVRaGFxbnpQU3hLbFloaGNwWXY5aGRTNVhmdjB2Y0F3RjVjN0Y0?=
 =?utf-8?B?UXVxZFowcFJDNDNGbUhVVTNnb0g0Q2VDMEU3NzJKZ2tGU0VxYlYwZEpwS0pa?=
 =?utf-8?B?VGhGVHRvMHY5dDFjdllkWjcxbHlhZzloVGlrY04wZVBLandXWnhleFhxSnJQ?=
 =?utf-8?B?SlV1aHdQeTZSU0IxNERzYzFxTG5Ya3VyQlVwTUdlanA3WTBRdTBnVHlhMVZa?=
 =?utf-8?B?YUVqSDMvVS84dW91aE82QnFRaG9YZ0xWTHduR2tVeEJwaEFOenZ3TlZhMDR2?=
 =?utf-8?B?QS9hT3MzVGwwTkw1ZTcyTUMrdW52aENXbktXSkhLbFJ4T3pSdHhDekdqcDFt?=
 =?utf-8?B?Vk9tZkhPRC9KY1gwOHdKVXloMFVPUXpWNW5WOHloOVcwclBRWk9wNm5oOVhq?=
 =?utf-8?B?bU0veHBGZmZNcStVckR0aFJCbmFRdTQzOWF5TjVoNkxCWWYyK1FmS1NuWFZm?=
 =?utf-8?B?Q3BZMkxqSlNaenhiUDhNWlNjREM3bXNXV05BenF6Zy9NSFN2TVdHTnZwNXE4?=
 =?utf-8?B?Tlp2MENxQVpiZkV6MTJoaFIxemhJTkdVSmtqaDRuQzBkY2thdnRpZzJzSSsz?=
 =?utf-8?B?MTFhb1ZQbHQ0VlZyUlNOaTRHNnlWdnJMbFYvcWhlWk9vclVhVmpDQS9QRGZk?=
 =?utf-8?B?ZCsrM1dzOEF0WVQ1Ykt4WHQxQWRSUkRjOXl5SXp2ZFVqSWc4Y1VOcmgxMkho?=
 =?utf-8?B?QS91VW5vakUyNE1wcHpmZmwzT2dGVFJHS1Q1cDl4Yzg4WVk5OEw3dmFrcTlo?=
 =?utf-8?B?aXhOR3NPV3pWcWdoMHFxZTkyYU54Qzh5ZDFiblBVNm8yZUduMmowUVh2OG5k?=
 =?utf-8?B?QU9ieFZhRDFnZU5PM1Z0a3JPenZwS0ZjQ0tVU3hyVkFEUmQyM2pEQmtWdDBs?=
 =?utf-8?B?a1ZPdGNUcGpSTXpXZDlIY0oyb0FTOGkwblZVOURaR3lRWmFCdHVtR1RIVEcx?=
 =?utf-8?B?emwyNExaMFNQenhsWktVQTNZSmFNL3lzaGtTcktQUk92QVgvZDhycVpVTGFX?=
 =?utf-8?B?dHMrNjZtMkdsSGxhT3Q1TUttbDJrNDlOc0YxTjl5ZGxLdXRwYXlaREswR0NK?=
 =?utf-8?B?c0NOam01eFFXYnNubVRGa3Y0SVMvMC91REpnWHdkdU1TZzNNNVBGWkJpYnNr?=
 =?utf-8?B?aXJSWnJjd1NjM1lpc3VTRHZvSEowVzBzT3VUMFlJUDlKMm9RMTBTVG4xTXNP?=
 =?utf-8?B?OUFoZnBnUHUrSjF4THVrb2kyTGdCdDZmdXJ6SEtLMUtCM0VITnQxVlFYSVdu?=
 =?utf-8?B?Slc3NUw0ZDNYVVFmVlJpVkdiNElRQnZDTjZqdnZwOWZNSWRVT21KTVZ6L3py?=
 =?utf-8?B?TFpkWkJIclFqNE1wRk5kdFVhN01VRkFSMzQ1aTV4L2I0dEZwWjFmNXl5VWNM?=
 =?utf-8?Q?3GcOIxMT8iy1lHP0=3D?=
X-Exchange-RoutingPolicyChecked: Mw0XBxkWqlMLoogbZ04+X55+1Zbs3cjzDZjt7jRjWO9u6ksotT8UK90Y3rJrAtEnSYNuAYV7M1ZSdFXnVTVKQ2hbaPi2hfpJIoaBYTEU1PlC2rjXcQ5+MwfYzcuHy4YE85t9ArARq9DwOY/Qu2ZRmkc6BFyhmnodIJev8mejNgaBszWIuksoki7qg+St/Bz8iZALJSF5yI52P1nl+mPVU60Imp9ArF6w52EfNok9vE8KeFYLqekI9hvazF2CRQVVuOcjxKm34n4c5KAWAlDpX1Angr12XyOzF4+yDJkNyt3qT6mS5CgIcLADRB+BJoPfs/dsFDJUWpKk7ZWpChJE6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: a45e9004-b54d-4f16-4419-08df5a93f6f4
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:12:46.1171 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9L/KMGSMrgoFO7RhZtfscv9C/gWSDIa374K4lWSE5c4xZjMW7uwdqyUNJgrUmjnENQ+B41+nebbVnQfI94DT/TX/1rujLI/M3hfptDEUid4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6128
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
Tools and small library objects that only need the macro have worked
around this by defining their own copy.

Add lib/igt_macros.h as a home for pure preprocessor helpers. Move
ARRAY_SIZE() there.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 lib/drmtest.h                        |  9 +--------
 lib/i915/intel_decode.c              |  5 +----
 lib/i915/perf.c                      |  3 +--
 lib/i915/perf_data_reader.c          |  2 +-
 lib/igt_drm_clients.c                |  5 +----
 lib/igt_macros.h                     | 28 ++++++++++++++++++++++++++++
 lib/igt_map.c                        |  3 +--
 lib/tests/igt_stats.c                |  3 +--
 lib/xe/xe_oa_data_reader.c           |  2 +-
 tests/amdgpu/amd_mem.c               |  6 ++----
 tools/cnl_compute_wrpll.c            |  2 +-
 tools/gputop.c                       |  3 +--
 tools/i915-perf/i915_perf_recorder.c |  2 +-
 tools/intel_gpu_top.c                |  3 +--
 tools/intel_reg_spec.h               |  6 ++----
 tools/skl_compute_wrpll.c            |  2 +-
 tools/skl_ddb_allocation.c           |  3 ++-
 17 files changed, 47 insertions(+), 40 deletions(-)
 create mode 100644 lib/igt_macros.h

diff --git a/lib/drmtest.h b/lib/drmtest.h
index 012de9dee..6e556df45 100644
--- a/lib/drmtest.h
+++ b/lib/drmtest.h
@@ -37,6 +37,7 @@
 #include <xf86drm.h>
 
 #include "igt_core.h"
+#include "igt_macros.h"
 
 int __get_drm_device_name(int fd, char *name, int name_size);
 
@@ -83,14 +84,6 @@ void __set_forced_driver(const char *name);
 
 unsigned int drm_get_chipset(int fd);
 
-/**
- * ARRAY_SIZE:
- * @arr: static array
- *
- * Macro to compute the size of the static array @arr.
- */
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
-
 /**
  * ALIGN:
  * @v: value to be aligned
diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
index 0b404ae53..330174b58 100644
--- a/lib/i915/intel_decode.c
+++ b/lib/i915/intel_decode.c
@@ -30,6 +30,7 @@
 #include <string.h>
 #include <xf86drm.h>
 
+#include "igt_macros.h"
 #include "intel_chipset.h"
 #include "intel_decode.h"
 
@@ -84,10 +85,6 @@ static char saved_s2_set = 0, saved_s4_set = 0;
 static uint32_t head_offset = 0xffffffff;	/* undefined */
 static uint32_t tail_offset = 0xffffffff;	/* undefined */
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(A) (sizeof(A)/sizeof(A[0]))
-#endif
-
 #define BUFFER_FAIL(_count, _len, _name) do {			\
     fprintf(out, "Buffer size too small in %s (%d < %d)\n",	\
 	    (_name), (_count), (_len));				\
diff --git a/lib/i915/perf.c b/lib/i915/perf.c
index 9eb1141d4..461501cc5 100644
--- a/lib/i915/perf.c
+++ b/lib/i915/perf.c
@@ -68,8 +68,7 @@
 #include "i915_perf_metrics_acmgt3.h"
 #include "i915_perf_metrics_mtlgt2.h"
 #include "i915_perf_metrics_mtlgt3.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+#include "igt_macros.h"
 
 static int
 perf_ioctl(int fd, unsigned long request, void *arg)
diff --git a/lib/i915/perf_data_reader.c b/lib/i915/perf_data_reader.c
index 2272ae2c6..1a555589b 100644
--- a/lib/i915/perf_data_reader.c
+++ b/lib/i915/perf_data_reader.c
@@ -32,12 +32,12 @@
 
 #include <i915_drm.h>
 
+#include "igt_macros.h"
 #include "intel_chipset.h"
 #include "perf.h"
 #include "perf_data_reader.h"
 
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 static inline bool
 oa_report_ctx_is_valid(const struct intel_perf_devinfo *devinfo,
diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
index 94e27f84b..5b7b9ba39 100644
--- a/lib/igt_drm_clients.c
+++ b/lib/igt_drm_clients.c
@@ -19,10 +19,7 @@
 
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
-
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
-#endif
+#include "igt_macros.h"
 
 /**
  * igt_drm_clients_init:
diff --git a/lib/igt_macros.h b/lib/igt_macros.h
new file mode 100644
index 000000000..546fb8d9a
--- /dev/null
+++ b/lib/igt_macros.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef IGT_MACROS_H
+#define IGT_MACROS_H
+
+/*
+ * Dependency-free helper macros.
+ *
+ * This header must stay free of any #include of other IGT or system headers
+ * so that tools and small library objects can use these helpers without
+ * pulling in igt_core.h, drmtest.h and friends. Only pure preprocessor
+ * helpers belong here.
+ */
+
+/**
+ * ARRAY_SIZE:
+ * @arr: static array
+ *
+ * Macro to compute the number of elements of the static array @arr.
+ */
+#ifndef ARRAY_SIZE
+#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+#endif
+
+#endif /* IGT_MACROS_H */
diff --git a/lib/igt_map.c b/lib/igt_map.c
index ffa1e6bea..e5e434aa8 100644
--- a/lib/igt_map.c
+++ b/lib/igt_map.c
@@ -35,10 +35,9 @@
 #include <assert.h>
 #include <stdlib.h>
 
+#include "igt_macros.h"
 #include "igt_map.h"
 
-#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
-
 /*
  * From Knuth -- a good choice for hash/rehash values is p, p-2 where
  * p and p-2 are both prime.  These tables are sized to have an extra 10%
diff --git a/lib/tests/igt_stats.c b/lib/tests/igt_stats.c
index f4c09e22f..f61ea94cf 100644
--- a/lib/tests/igt_stats.c
+++ b/lib/tests/igt_stats.c
@@ -23,10 +23,9 @@
  */
 
 #include "igt_core.h"
+#include "igt_macros.h"
 #include "igt_stats.h"
 
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
-
 static void push_fixture_1(igt_stats_t *stats)
 {
 	igt_stats_push(stats, 2);
diff --git a/lib/xe/xe_oa_data_reader.c b/lib/xe/xe_oa_data_reader.c
index b463f63c4..125dda7c5 100644
--- a/lib/xe/xe_oa_data_reader.c
+++ b/lib/xe/xe_oa_data_reader.c
@@ -15,12 +15,12 @@
 
 #include <xe_drm.h>
 
+#include "igt_macros.h"
 #include "intel_chipset.h"
 #include "xe_oa.h"
 #include "xe_oa_data_reader.h"
 
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 static inline bool
 oa_report_ctx_is_valid(const struct intel_xe_perf_devinfo *devinfo,
diff --git a/tests/amdgpu/amd_mem.c b/tests/amdgpu/amd_mem.c
index 310ddf1a2..dd5220aac 100644
--- a/tests/amdgpu/amd_mem.c
+++ b/tests/amdgpu/amd_mem.c
@@ -37,13 +37,11 @@
 #include <sys/prctl.h>
 #include <pthread.h>
 
+#include "igt_macros.h"
+
 #define GB(x) ((x) * 1024ULL * 1024ULL * 1024ULL)
 #define DRM_GEM_MAP_SHIFT 20
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
-#endif
-
 static void test_mmap_large(amdgpu_device_handle dev);
 static void memory_alloc_all(amdgpu_device_handle dev, bool userq);
 static void amdgpu_memory_alloc(amdgpu_device_handle device, bool userq);
diff --git a/tools/cnl_compute_wrpll.c b/tools/cnl_compute_wrpll.c
index 9caf69f13..fcea58592 100644
--- a/tools/cnl_compute_wrpll.c
+++ b/tools/cnl_compute_wrpll.c
@@ -31,7 +31,7 @@
 #include <string.h>
 #include <math.h>
 
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 static inline uint64_t div_u64(uint64_t dividend, uint32_t divisor)
 {
diff --git a/tools/gputop.c b/tools/gputop.c
index fb1ee0fcf..6b3b95003 100644
--- a/tools/gputop.c
+++ b/tools/gputop.c
@@ -29,6 +29,7 @@
 #include "igt_core.h"
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
+#include "igt_macros.h"
 #include "igt_profiling.h"
 
 enum utilization_type {
@@ -42,8 +43,6 @@ enum intel_driver_type {
 	INTEL_DRIVER_UNKNOWN,
 };
 
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
-
 static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
 
 #define ANSI_HEADER "\033[7m"
diff --git a/tools/i915-perf/i915_perf_recorder.c b/tools/i915-perf/i915_perf_recorder.c
index 3f3692dc8..e8842c5b3 100644
--- a/tools/i915-perf/i915_perf_recorder.c
+++ b/tools/i915-perf/i915_perf_recorder.c
@@ -50,9 +50,9 @@
 #include "i915/perf_data.h"
 
 #include "i915_perf_recorder_commands.h"
+#include "igt_macros.h"
 
 #define ALIGN(v, a) (((v) + (a)-1) & ~((a)-1))
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof((arr)[0]))
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
 #define MIN(a,b) ((a) < (b) ? (a) : (b))
 
diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 6155272eb..4b94de998 100644
--- a/tools/intel_gpu_top.c
+++ b/tools/intel_gpu_top.c
@@ -49,8 +49,7 @@
 #include "igt_perf.h"
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 struct pmu_pair {
 	uint64_t cur;
diff --git a/tools/intel_reg_spec.h b/tools/intel_reg_spec.h
index af396a294..b8c6d9e99 100644
--- a/tools/intel_reg_spec.h
+++ b/tools/intel_reg_spec.h
@@ -24,6 +24,8 @@
 #ifndef __INTEL_REG_SPEC_H__
 #define __INTEL_REG_SPEC_H__
 
+#include "igt_macros.h"
+
 enum port_addr {
 	/* Negative port numbers are not real sideband ports. */
 	PORT_MMIO_32 = -127,
@@ -77,10 +79,6 @@ struct reg {
 	char *name;
 };
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(x) (sizeof(x)/sizeof(x[0]))
-#endif
-
 static inline void *recalloc(void *ptr, size_t nmemb, size_t size)
 {
 	return realloc(ptr, nmemb * size);
diff --git a/tools/skl_compute_wrpll.c b/tools/skl_compute_wrpll.c
index 0e5965cf8..7b6913516 100644
--- a/tools/skl_compute_wrpll.c
+++ b/tools/skl_compute_wrpll.c
@@ -30,10 +30,10 @@
 #include <stdlib.h>
 #include <string.h>
 
+#include "igt_macros.h"
 #include "igt_stats.h"
 
 #define U64_MAX         ((uint64_t)~0ULL)
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
 
 #define WARN(cond, msg)	printf(msg)
 
diff --git a/tools/skl_ddb_allocation.c b/tools/skl_ddb_allocation.c
index ff4c0aaff..3fb308ca8 100644
--- a/tools/skl_ddb_allocation.c
+++ b/tools/skl_ddb_allocation.c
@@ -27,6 +27,8 @@
 #include <stddef.h>
 #include <string.h>
 
+#include "igt_macros.h"
+
 /**
  * container_of - cast a member of a structure out to the containing structure
  * @ptr:	the pointer to the member.
@@ -46,7 +48,6 @@
 
 #define I915_MAX_PIPES	3
 #define I915_MAX_PLANES	3
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 #define for_each_pipe(p) for ((p) = 0; (p) < 3; (p)++)
 #define for_each_plane(pipe, p) for ((p) = 0; (p) < 3; (p)++)
-- 
2.56.1

