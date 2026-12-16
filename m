Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CBD606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 07:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFP7zYZF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFAB7112314;
	Wed, 16 Dec 2026 07:18:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B3EB810E237
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 07:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797405441; x=1828941441;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=r06IQNqOKKAag60sN29a+mjYlFigW83QxguOVP9cYV0=;
 b=LFP7zYZFDCE1jistLHMRscepcgqPZNs7kC9qumH6gwLf4koy7o3m2Jbt
 kJV/5jg/LNJ1lH2nlwttBcb74KrsB2hzTpjX1/0J1uM7HZlAn1grAWQcD
 3V1oieFHsPY9g/Ls88F8hpiP2McKso/s0HklN+ZzBxe7O3aw1oZaFmtuQ
 VhuXT33IBGH2zlgpOcfWLhI+Gj8ToYogPoyAOQoB5UY8Y6G16SUb+kmil
 MQ6mcSrv78bHBfM7g8IDILumS2v0WWFiVXttSeKbuaNescQAp44ud1Fqj
 BCGLZvKOizVZ85zwJPYKvrvtX33p+mtYLEh8jVlaW3IfwannVYO6CuwMH Q==;
X-CSE-ConnectionGUID: xq1uw5G9SUaW/0ZWxZo0mQ==
X-CSE-MsgGUID: Up63a32hSZuLK4298+KbKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6398111"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6398111"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:17:20 -0800
X-CSE-ConnectionGUID: QwtGQ3ZAQVGPFMUygRamwQ==
X-CSE-MsgGUID: YD5JSBsaShyKHkkXcvf2mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17324507"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:17:20 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 23:17:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 23:17:19 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 23:17:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gW0r11suDe+miM2SLppTevsFO8h340s6kBHp78S4tMbOUwmrwfIPr3jnFI5ZbQdnhCZnQnEaZD1zh1mCoCJMdgGJABMI/5p5v5B8iU2NYZ4+aOu7cv2xaHNtm1Yk/CHD6nouBOwWBQOycjZbDUk2eiXBDsOhrEBIY6xvYp0JVfzIjqY9QpXCkisgqQtAxjPj0aM14EqQWANdHmfiw4cqCEfc7BBBk9kqC1lGJb0BoJOwraGTZCKOOkeGcG0rC358aM0BPQ/2OB/wVk4jgE75W/OchVK0LeZ5KvQhU/Am+XpgRNTvKKlibSywc70aXeoEUQNlzPQgIp3NrZpiRjt6Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r06IQNqOKKAag60sN29a+mjYlFigW83QxguOVP9cYV0=;
 b=ZDvMEEtF38wdJ1olDQgFn4NleV+T16O8SAMB8i4eleHPxVtl0p+QmdCg/vpaefEP2kw8chDibIdBT0YZs1jSuUi/SYAtSehiHfFBzj3/shkbTiOOBH0dNgJiEXSU/CKNkbVcwt7lM1iM48PT5Y289beBgJHpFY6jKcw71sdKV8MMW1oh/dTpqU5a0t3UkD07jEnV2cw20MiAlFzOgAvkXSAAMtu8LtzdUj+zNmS7FhULLNXJrxXqC3uWoC/cfaZ6YV+uhXe+g2FXNW6qXNjNyDNEtVBldHsc//hCzU65IgjYZ9DGWnUdSzOX8e1N+CF9+oPwxQMOmUfgXEvdqnOfZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by DS6PR11MB622039.namprd11.prod.outlook.com
 (2603:10b6:8:52b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 07:17:17 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 07:17:17 +0000
Date: Wed, 16 Dec 2026 07:17:08 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, Peter Senna Tschudin <peter.senna@intel.com>
Subject: Re: [RESEND PATCH i-g-t] tests/intel/i915_hangman: Add
 engine-error-state-skipped-capture
Message-ID: <gjyhpoqwii6coac5gmmt3ape43yktjqn7l3h2j5ddonxjkhwed@jeovkjr4hh6i>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <8eb21182020ac89581fbecfdd78433c532e7876a.1796815545.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <8eb21182020ac89581fbecfdd78433c532e7876a.1796815545.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: WA1PEPF00005B73.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::60d) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|DS6PR11MB622039:EE_
X-MS-Office365-Filtering-Correlation-Id: e2b27c74-686b-4d36-300c-08df5b449e00
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261022075727099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: KAgwcmHUnyhs66AkCOE0ezn+qrsGZRamw3RpzKXD7p6U5yOjcQ7ir9pksCOVL9Ap7scPpRXTysvURRJOwXy3mde39QzB/iA80qwR+Vhnol4DgNYf/BQIj378CS/H5FrktoSaIwXIX8psBrTS1yPGOsg24lsr32Ra+5QehOT0KR5T8B4uI6LHjniHlFEk5zgHrlN8tSioutn9o2LO38GEHArW+Ay1V2Tv783od2dn3ixf5Z1oZdhIyMFLj4FJ1HGQZr8J6DpzYimeUqsxr2zAtqy2bGP4qXn73HwnLwhu5nu1gYdgeiSUqx6FEKeN3B4JjuTS/hY/D8Izm+gcoU/Y2ioM1ArK/czLTuJLPa03YXNF/pzpLWvKBf3cG7DNCTU+sinSrlbUGDAY6TPaoN+LgAS3epbWiKQW8zKwdoQEf/xYybpZoNtBOVQL6Xm37GtoiMKVM3fkI2In2Gn1lZDNPU5JZKNQ1JFkIjDF0cZAp0ckGFjRm+UIodMj92VDA2ztgxoOm230ccqt0rq6bQ3ShX6pi9kP11rfNRPBobsQBmKIInUUzfFvF+7Jes4jnZdZzf/yJx+Bfq4N/fpP+2XvrdlgR/H0JBfLex8LSIe/+tk5+yU1nhDjIv0eweRgAsiE8byuY+gRh6g4zgxvtpA9KLfSQjOgJHGsrx3DKslh/bg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261022075727099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NE1OZmd4S3BUdTdORFBlbFhmVHhZcEVkUFVzZE95TG54aFVTaVdYUWpkZS9R?=
 =?utf-8?B?b0w5VFRyVkJWaTNmZDBhbVBRaFBmSGxSVlFVUUVEZGRWUllKYVozZjlzKzZt?=
 =?utf-8?B?c3A2dEVleEQ2RUV0UzkyeTFEbkNOekc3UUdVY2RlQWFYMklYSk1LaGR5cmV4?=
 =?utf-8?B?MnZrT0ZRMUVDVU02b3JiT2dNdnN0WDZQdFNkMHN4Y20xNUk4cEhBM3I0dmNE?=
 =?utf-8?B?Tzdxdi95Y3BwYThuODNVdkV2YmpybzczREF3cjlpNGRXNXdZOTlpd3Z2cjZ1?=
 =?utf-8?B?NW1VUy9KczlzUi9mcTlDemZmYVlHei9WTVZSMWU1ZW9NZTVOQVFBN2FLS2lT?=
 =?utf-8?B?RnU2TGNGcU9EdFZRU3BkcW45MlArTTBhQU9CZ2ROa2dMN3BkZmQzeE94TTc0?=
 =?utf-8?B?VE8wZjAyajBQSzkzT0NPSUVlSUJWcGR0L1NLUVY0U0dBL0oyb3EzQmoxTGFP?=
 =?utf-8?B?elVPb29kM1dLaXJaeWtSb3V2dncxYjRnY00xVXFoTGFpYVNndEF2bVk1TWY0?=
 =?utf-8?B?MEQvT2F0MC9HZ3FVTnZXeE5yVXdwTFErandhWUsrN0dRZnY1UG1vTlVRTmt2?=
 =?utf-8?B?MHk3TXVnWXR6YnF3UDJaOS8xaU1JdFF3bmxVKzdGSTF4Mk9LbWYzaERyR3hV?=
 =?utf-8?B?aTlpeGFhZmw3OCtMMXUyVVpIQkkycU1SODJ5MmhRektHNTlRRkJ5bHhHaDc2?=
 =?utf-8?B?RHkxb2NQRVdJUlIrK0JhWE4ybG51UjdHSkhPdTJzb0lReVlOTDJudGZYeXV5?=
 =?utf-8?B?K3dzQnJYVEFwRWZuNjdhNjBkd3k5TUhtbWh5dnRKTnQyanBsdlA4aUUvMjVt?=
 =?utf-8?B?WVpxN0twMkRjTTBVMmlNVm5iQkN4K21GTGVEVEVRS1dLTGczWENwOTl3VkND?=
 =?utf-8?B?NjNSaVBCWDN5WjVWLzR1RWROUUdGQTQzbzR2ajZXZ0FuWjJyU09JdEJPOGdL?=
 =?utf-8?B?VGc5VThWMFVmalkzMU0xMTZyMXpWT1VWNlBYcy9rVTRKN09TZTRnNWpicWNt?=
 =?utf-8?B?K3pLQ2lWeEYwZUtiMW90UXdQS0JUd0tyeU5MaTZmSGR3aGR3dGxNVEtMTGRv?=
 =?utf-8?B?OElaSXBwM3ZkL1NaN3NwQ0pMWFp2ZXZSR3NPVjgyZS9lL0JEb1M4SGVEOUgx?=
 =?utf-8?B?cnI3ZkNRY3MxalJrbUpqNnA0Ym5FTncybThlbTl5RlhYblhISUsyYzkweW1m?=
 =?utf-8?B?MTNSWEhtZFkrNWxzTGtNaHhiV2E0ckdkNWxBSTJIVlBvK2dtM1lTVnRXZnZv?=
 =?utf-8?B?a3NWYWpqVTRVblhsVW9MSmlRM3A0aGhDYzhReFBWNFZEdUhGY0piT1RQT3RU?=
 =?utf-8?B?YkFTbmxsaWx3WWlMRkZrUmZqUDlsNTZ6aFY1VUN0TUw3OVBRMG9OQkU3Rm9J?=
 =?utf-8?B?WDRxbkhPL2FaMEFGbFJuOVkvdFRKV0lzWjJOU2VIcDEybmdPbG8yK0o0YWEv?=
 =?utf-8?B?VWJlWkJVdWp0ekRkUTlyM25GUGFiNnNyWXFQeTNIL1V1WG1wQ3BUcFE3MCtK?=
 =?utf-8?B?NktMendCSEFaanlYTU5yY3RFak9jc0tYUnRkNlZKLzVHMGgvUzFTSURKZVVW?=
 =?utf-8?B?clIya1NSMGF3TlBKdEhLSVBLWmwwSXY4SC9xbE5kaSsvSk95RUtPREtLTUZj?=
 =?utf-8?B?cVppNHp6T0RJcUEvN0p4U29Ddjd5QjBSaC9Qak9INWdsYjkyVUV5d2djS3Zu?=
 =?utf-8?B?MlpYU3pxamg3SXZxK0JOYjBnTm1rVm53cG9IVmlFaVowTTBQVmNKUHZoNDdI?=
 =?utf-8?B?Zi9iaVNTU0MzTm5QT0hOemQ5VHJzVmk0d0E1YkRpVGo4L21ucHE3QUtlZXFL?=
 =?utf-8?B?UmliZC9jZXNqVUF5TjJqK2lZQTZMY3YyWHFTRnp1YVBuUzFFTjFBMUZRNUNy?=
 =?utf-8?B?dnpHeUNMNkFWN3p0WkVvK2JkY1o2dzRtZTRnMEhBQVU4V3k1TXMxY2NvZVB0?=
 =?utf-8?B?elI0QTNxVCtzM3F6L0N6MUhza20yUCsyYzcrM05MOFJwT245aWdaL3dpRDM4?=
 =?utf-8?B?OWxPZDlpaHc2ZVUyWGlweGNsUnRudG5wbnFQNFQ3VDBTbkVNNlBiTXR1cW5C?=
 =?utf-8?B?VkZnWUlPSi9hNzExNHFBQ255eDJTMGRyc2lQR1ZHdzNKeGdnUHp1bnJjQ3JO?=
 =?utf-8?B?ZHRUdk1MY2luQWlha0Fld2RaTzRrVXc2eS9FeTMwbWtrcklwZnl6Nk5wY0J4?=
 =?utf-8?B?bjEyNUZielNXem5wa1cza2JzcVFYU1dDSWV5L3lsT21mSGcvVENRLy9jTncz?=
 =?utf-8?B?MmRhdG52eFZoYWc3SCttY3ZrUWhNemVYVkRUUUpRKzZ6SlBkS09VdUlabzZa?=
 =?utf-8?B?a08vb1d5eHlpOWlDdGsyR2VBOU9IbXFwelNGTjlhTUE0eVlzS3hVVkRmaG9l?=
 =?utf-8?Q?GitptJlJZo3hkDN4=3D?=
X-Exchange-RoutingPolicyChecked: DmB3EoYtHS6yF2R+l5UKbozBntJQcSVyLgquLRByydOpcRx7zzwx7pxOFbF9Gpc2q9QQpDv+Tla7n8efXXGLpjhbQ2nDglBfIy9rLF100uJXuigVS7YP5oddgVd7LUs/jf60lsAX2uZUWrn7QhYdXBxjm9dRTUipz2uHunznQCFSSKxmvStU0wTtvrpnzM76VRGPnh5T/UEjYKTEL6YkJ45pWMaba3dznclOPpjwOfs8Z5ZPhjUSJRt7JJUBMh6Q01YXMxA1NpARLWWtf/cMYiqlTYzgNXMEkosrER5hC6lLCScP7yBgqYQQsW0Ivbc7KEDGICSIO3m7FhgzFvsz6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: e2b27c74-686b-4d36-300c-08df5b449e00
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:17:17.7584 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yBlEEeSclMwoTAUlPdie65tMVl61LDZvVPFziOTs4qDd+dTBFD6yLrM9UB/v1z18dxBujrx2cWnGV2MJ5HNlJHTedW0J9033WnmuM8APBxk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB622039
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-09 at 12:26:32 +0100, Sebastian Brzezinka wrote:
> Check that a hang whose error capture was skipped does not leak into
> the error state of the next hang.
> 
> With error_capture off, hang a context on the first engine and keep
> it busy there. Then turn error capture back on, clear the error state
> and hang a second context on another engine. The new error state must
> list only engines that hung. A stale engine->hung_ce left behind by the
> skipped capture shows up as an extra engine with "hung: 0".
> 
> Needs GuC submission and the error_capture parameter, skips otherwise.
> 
> The test is based on the original written by Peter Senna Tschudin,
> and was partly generated with the help of AI tools.
> 
> Co-developed-by: Peter Senna Tschudin <peter.senna@intel.com>
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tests/intel/i915_hangman.c | 105 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 105 insertions(+)
> 
> diff --git a/tests/intel/i915_hangman.c b/tests/intel/i915_hangman.c
> index 9414641a4..3e636e130 100644
> --- a/tests/intel/i915_hangman.c
> +++ b/tests/intel/i915_hangman.c
> @@ -70,6 +70,12 @@
>   *   Per engine error capture (engine reset)
>   *   error detection
>   *
> + * SUBTEST: engine-error-state-skipped-capture
> + * Description:
> + *   Check that a hang reported while error capture is off does not show
> + *   up in the error state of the next hang
> + *   error detection
> + *
>   * SUBTEST: error-state-basic
>   * Description:
>   *   Basic error capture
> @@ -441,6 +447,100 @@ test_engine_hang(const intel_ctx_t *ctx,
>  	check_alive();
>  }
>  
> +static void hang_engine(const intel_ctx_t *ctx,
> +			const struct intel_execution_engine2 *e)
> +{
> +	uint64_t ahnd = get_reloc_ahnd(device, ctx->id);
> +	igt_spin_t *spin;
> +
> +	spin = igt_spin_new(device,
> +			    .ahnd = ahnd,
> +			    .ctx = ctx,
> +			    .engine = e->flags,
> +			    .flags = (IGT_SPIN_FENCE_OUT |
> +				      IGT_SPIN_NO_PREEMPTION));
> +
> +	igt_assert_eq(sync_fence_wait(spin->out_fence, 30000), 0);
> +	igt_assert_eq(sync_fence_status(spin->out_fence), -EIO);
> +
> +	igt_spin_free(device, spin);
> +	put_ahnd(ahnd);
> +}
> +
> +static void test_error_state_skipped_capture(const intel_ctx_t *ctx)
> +{
> +	struct intel_execution_engine2 engines[2];
> +	const struct intel_execution_engine2 *e;
> +	const intel_ctx_t *ctx_a, *ctx_b;
> +	unsigned int count = 0;
> +	int hung = 0, not_hung = 0;
> +	uint64_t ahnd;
> +	igt_spin_t *spin;
> +	char *error, *s;
> +
> +	/*
> +	 * A skipped capture, here because error capture is off, must not
> +	 * leave engine->hung_ce set. The next capture would report the old
> +	 * context on an engine that did not hang, or use it after free.
> +	 */
> +	igt_require(gem_using_guc_submission(device));
> +	igt_require(gem_scheduler_has_preemption(device));
> +
> +	for_each_ctx_engine(device, ctx, e) {
> +		if (count < ARRAY_SIZE(engines))
> +			engines[count++] = *e;
> +	}
> +	igt_require(count == ARRAY_SIZE(engines));
> +
> +	igt_require(igt_params_save_and_set(device, "error_capture", "%u", 0));
> +
> +	ctx_a = intel_ctx_create(device, &ctx->cfg);
> +	context_unban(device, ctx_a->id);
> +	ctx_b = intel_ctx_create(device, &ctx->cfg);
> +	context_unban(device, ctx_b->id);
> +
> +	clear_error_state();
> +	igt_info("Hang on %s with error capture off\n", engines[0].name);
To me this reads like a hang detection instead of declaration
of hang you are about to trigger. Would you mind changing it to:
"Hanging %s engine with error capture off\n" ?

> +	hang_engine(ctx_a, &engines[0]);
> +
> +	/* Keep the first context busy on its engine */
> +	ahnd = get_reloc_ahnd(device, ctx_a->id);
> +	spin = igt_spin_new(device,
> +			    .ahnd = ahnd,
> +			    .ctx = ctx_a,
> +			    .engine = engines[0].flags);
> +
> +	/* Start the second hang from a clean error state */
> +	igt_assert(igt_params_set(device, "error_capture", "%u", 1));
> +	clear_error_state();
> +	igt_info("Hang on %s with error capture on\n", engines[1].name);
Same here.

> +	hang_engine(ctx_b, &engines[1]);
> +
> +	error = igt_sysfs_get(sysfs, "error");
> +	igt_assert(error);
> +	for (s = error; (s = strstr(s, "\n  hung: ")); s++) {
> +		if (s[9] == '0')
> +			not_hung++;
> +		else
> +			hung++;
> +	}
> +	free(error);
> +	clear_error_state();
> +
> +	igt_spin_free(device, spin);
> +	put_ahnd(ahnd);
> +	intel_ctx_destroy(device, ctx_b);
> +	intel_ctx_destroy(device, ctx_a);
> +
> +	igt_assert_f(hung, "no error state for the hang on %s\n",
> +		     engines[1].name);
> +	igt_assert_f(!not_hung,
> +		     "the error state for the hang on %s lists %d engine(s) that did not hang\n",
> +		     engines[1].name, not_hung);
> +
> +	check_alive();
> +}
> +
>  static int hang_count;
>  
>  static void sig_io(int sig)
> @@ -627,6 +727,11 @@ int igt_main()
>  
>  	do_tests("engine", "engine", ctx);
>  
> +	igt_describe("Check that a hang reported while error capture is off "
> +		     "does not show up in the error state of the next hang");
> +	igt_subtest("engine-error-state-skipped-capture")
> +		test_error_state_skipped_capture(ctx);
> +
>  	igt_fixture() {
>  		int i;
>  
> -- 
> 2.56.1
> 
The rest of the code looks good to me:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
