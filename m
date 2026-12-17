Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECE1606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SSEc3uq+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B386310EFC2;
	Thu, 17 Dec 2026 11:54:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A55D10EFC2
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 11:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797508423; x=1829044423;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=Wy3GiHTmaSMCq8He0bDc+Xvm1FW7ORoIIeori85h9/I=;
 b=SSEc3uq+Lu4FkkIH4mVBtiPsaAEcawGjmbKGtSls7i1kYu3nBtB9MNim
 dyXa23c+Y89wTjRTuxKtBooG0IXym/1MGCMaU3pVvAURu1EWaRTq610Fl
 TcteTKEXNtxz996hX1PSBs8aRXqAp7ulIOudb4U59CQgaYuFtenctqJy7
 DvEOBxTinBvwhZJAjRNV6SXIxyQyS8DRilK9XcYTYAABjUpHPVc/gZvzO
 kKzFodwNT4EEp3c9uNwta899agkBmKvgEbaSUw6W/V6yOKdnzEi8jIhAK
 wMnXfzzOVRhsCuUwHj+qOwFrr1f4GTD8lnFaxMiWF/5+I1cLK9ci2XKI9 Q==;
X-CSE-ConnectionGUID: uO0yV7zrQ7aPRDTE7UY+7g==
X-CSE-MsgGUID: Gtuw2sqzTq+e4/GJ2akG/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6549387"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6549387"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:53:29 -0800
X-CSE-ConnectionGUID: vJ4x9/YySb+IqRQNqiicfw==
X-CSE-MsgGUID: LOU12kOXQwmJnJmAnDJXoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17511077"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:53:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:53:28 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:53:28 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.25) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:53:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LfJ+1Sb/N8N9gPn7agwTwfiOfBcvx0EaeRYe+tY1NjlYPvTRUMN7431bCZ6C2ebRX6+K+7C8j/h6BgXy0IshisPu9T7U0C1eZHS6bGcxm8bUJ1RTfE4TC8kYCVlC6iEaOR0i8OIvpE5qlV/dvqPN/uwCnqM0lnKtLz5WKknEN/eBN/VOVP412aSIU8g0NBWKXq3AbIBcyREwPpRIwjNeuLMeNiNxkaU6QcuocbqfFpWQDiN9DUP6bMC/U6omz2dluCbcjkUIDUm4C/C5kGgk7unsil/GS2+29rklYoJgtXlNIfMYgw79wQTAVPXzuaQDS7Cp1CfVagL8z0QdJWArrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wy3GiHTmaSMCq8He0bDc+Xvm1FW7ORoIIeori85h9/I=;
 b=uKSef2I5gnCQvEALoczU9ixFceMwKJ19doQJfGL85BZNKkFOoh4Zuv+JkQ1XGswSqpIW9jsZo90Em44cENLYL+6i0GOZboZy4hPNyBr3Zaa0bnKNav1xGQCvltj+45xhAOoEJQbGUfIa3YXbiViGkyqgA0JlnUdwFMOTsR5FT1d5r88jpiAiZ2tA6IdnqiFz27R6ny+WSNNT8+QXqoX5F1Yo62gUGpGzcQgB3zxJ+kIjd1hQwD0fOGvby9ZVddG2RliI8NsdiO+aLnJIwmtOPwKzScOYQWQBHnXQ6ajr6+4DkgyMMwdfurst5mjyaOBnqQL920ibRBEV/fusH76Fcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SJ0PR11MB4975.namprd11.prod.outlook.com (2603:10b6:a03:2d0::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:53:26 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:53:26 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 12:53:47 +0100
Message-Id: <DNMZK3RPXUW3.27RNO225UB2PO@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 05/12] tools/gputop/xe_gputop: use the shared
 igt_gputop library
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Krzysztof Karas <krzysztof.karas@intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>
X-Mailer: aerc 0.22.1
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <c77d8cda5233e9d27b94e10908290d6c793e0829.1796734916.git.sebastian.brzezinka@intel.com>
 <7h2bwx3xgzsahmvlfppeaomxa4djvczu5u7llym2qvlytsj3rz@wfdn4ctiqu5i>
In-Reply-To: <7h2bwx3xgzsahmvlfppeaomxa4djvczu5u7llym2qvlytsj3rz@wfdn4ctiqu5i>
X-ClientProxiedBy: WA1P291CA0008.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:19::19) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SJ0PR11MB4975:EE_
X-MS-Office365-Filtering-Correlation-Id: 872a3a72-565c-42cd-bc92-08df5c345bd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|22082099003|18002099003|56012099006|261022105027099003|261026140227099003|261028144727099003|10067099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: S270sQe+nSuwogzhMJTVCTWdCr4Kq1qXAoEuCMzLvYhpG9JBJo46eJIyfFbBAQyZVFpwbaYjVI8NFpdUi2XWH4eRS9ERgJMu8BwXuJri30GXMS6Rw8kEmiqPcKnWGBQFU2WIzNn+Fe10TLhcdGSEtFd50uXct7bInVKXJW8SWX9STZ/D80Q7oF3wO7dQraYD81HsCnf+pyJ76gzLl6/UgsidbtwO/EmWEqwlYBmljvZvUuz5/WGULVuGSPmraAGSBPQr4d9aht/dPrQOGUc+IeC4QhSZkfy/yJo1AogcglQt6RwRT21tzBSmiTXCAxU3OOExqfhcf29O6CSX4O5WI9G5JUI32ujRhbY071FSc369+q3MW3RU/2nX4D+c+7kUcPeN9WIzLiB0836jx1AJmrZatK8XYxhgMrVeDNdJPi/dX7HliwGZqCpVvsBHNv4SPbRHN8YwGDxsVuZT4j1ufva1UNT+WUBpQHWKwtrT2DeIsM9WQ8afQp5x7sFtW4OGq8IJiNepH2kgyta86sZJTIpnMS54kPh3N2atRr27u81Ar3xO1dtylsZEwet98H1OVAG/mGChOie18R1XGWhK3XmWMBbc54arWQ9aGzoRRtahlJaR4lL74H/gI6yR8310ejQKTl4EtcN0Q1QcGZfdt40XdB5wg4Nst5c5xW0g7iQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V1BwZ2dFbHdPUDlMNVZtMEFxdTZRNm5VNWlkdWtYb1JNUHBhanZoSzNsV0da?=
 =?utf-8?B?QnRZbkJDQjcyZlgxZ3c1alVVZE41L0dpNTk0SmcyWkZqa2gzNDMrTXAvS2ov?=
 =?utf-8?B?TFdsNk5IWDJSbFdqWXpOb3J4NWd6dnhiOHhWR3grTld0Rmh6Slk1WDNRZTNE?=
 =?utf-8?B?OVhkT1EzaTQxTDN5OGp0UHZwOTl5NDEyTHJZNHBDS2VqbWsranFFclVEUVdo?=
 =?utf-8?B?eWVxeFJ1NUQ2YkxoREQ1N0U4ZC85c0JqbjVOZHJEQndkalhRWHc4bFhZWHpo?=
 =?utf-8?B?emdvcHpGOTlSaFZ5eHRJQWNUQ3QycUEwWWo0QmxXVGxpQ1dGYk5IWTI5Ymo1?=
 =?utf-8?B?dE1KV2E0VFkydVJzVkpQdFJIUWV0UEZUdno5L0d5REE3aDU2Z01PaUhjdGtL?=
 =?utf-8?B?NXg3N3JoZVhtRkExQnVQY3grdkk2eDFKZHI2ZlNrNUV4d0RicVFMQ2s2NCsw?=
 =?utf-8?B?ZjNxa0tSelVuYXRxdnVuSmdOeGpkci83VERUMkRCbFVKdFBvSG5LVi95K1JY?=
 =?utf-8?B?Vm1MZGZXRjFsQmRRM2N6OWw5MURESXB5NWZqZitvZjNoVnppazFuYXRPSy9o?=
 =?utf-8?B?OW9sbFIxNjFGZHpGQVloVG9RVmplRXQ5TnN4YkhlazJ3c3ZGd3lqeHQxemtW?=
 =?utf-8?B?K0tRellDY3ZlVkR3TjNyczJ4cHVlYThkcFBGcExFRkFHaWtTanRGWXdweDRv?=
 =?utf-8?B?MXBUMklaMzR2R2Z0R2NJdGZ4MHM2OEtDeWtEeUVMVkxRMkk4SmdVOWlBUTBX?=
 =?utf-8?B?WXNERjI0UGZkdzkwVFVJZ3dDMm8wSWFJM2x0bkM4NHdhbkJ6S1ppT1RtUUVr?=
 =?utf-8?B?RWJIY3hTL1V4WWtpcTB5YlMzYTkzYk5tbGJ5SEdFUjVhRlJ2RUVlekRXK1V6?=
 =?utf-8?B?RVV4MVRTTkFqdlBkSW42SU1RQ2V0NWsydkhqMWRKNjlmdDlBN1pqSURlTXVK?=
 =?utf-8?B?TjZXdVZXK1ZsUEdlMjZNWXdnYys1Q3k1djNCZkpiR2xLSksxenFmalNtM056?=
 =?utf-8?B?QVAxc1ZuOU1UbEVWTmNZdGwvVFgvY05MUnRabUZXNElTT3U0cDNnRG5lK05m?=
 =?utf-8?B?YWpvQlRyYjVFQnZ0OEt1RWphcVlHZkg1UWlTY1hXclNsZyt1T2Q4YlVGV2ps?=
 =?utf-8?B?ekVNUGNFY29Edmdtd1Q1NlpaRFNaK1lFOW5wbTFMSTJ3Ym45bVA0MWdBd0lY?=
 =?utf-8?B?Qm9qK2tDaGl5bEU3S21DWUNTWWJSNFg4aFc0MDlKYkFIdGZPdWJoTnlCcjBR?=
 =?utf-8?B?ZktLUWdTZ21iZkJGNk0wNUVYNWo3aEJQQUJXcE5qcytOckltZEF1b0o4VXlF?=
 =?utf-8?B?K3R5U1FjSndYOStBRzNyY1U5dEgxRzMxbURhUkQ5QlZrSGhPSHMzYkR4TklO?=
 =?utf-8?B?MDljcEhDZ0dsZGliUHdLaXhGdlZlOFNjYXRrUlpFOHJiZ2xSS1FVR296bldt?=
 =?utf-8?B?cm9EL1dRT2R1bDJPLzBoa2NJblowU1VKbDVXL1RLRVV1c0hNeXlFcDIzZDdU?=
 =?utf-8?B?aGxRQTN1YXNwc216WjV4QUJDbXh3MW8yZjh1RFFaWCtSTEZaODhWSHZyRmFw?=
 =?utf-8?B?L3d1V3RqdG96T1VtSmJueTVNWnQzVXZkSDQ2a3ZSNzRyeGpYVXRmUjdLeE4x?=
 =?utf-8?B?eWVyb3ZOWTRMbzByeGtnQ2h2OW96QXRJcUJDN1E3dTVMcGF6N2kyS2FBeTlr?=
 =?utf-8?B?ZXE3QlRkcGdaWUpvQUxUcmJOd2hkdzFkbWVFWFMvYXNiWFc5ZWw5Si9CUlNa?=
 =?utf-8?B?TDBIQTNHVXFJbENaamFRbEM5ZnM0QzVZY3R0UldtRXlZblNQNWFXMkhQNU0v?=
 =?utf-8?B?aExSVG9WQzYzSzV2SEtKM083WkxQQU8zNzQyWnhTcGFvSXd4VlRxUkx0V3lG?=
 =?utf-8?B?NHB5THdxdTdoL290OFpMdS9ESkF0M1NmYVpNeUU5cUwxVXpucEYvTkNyRU5E?=
 =?utf-8?B?MDRTckh1aGJuR3NyYzZ6T3JaMWFySWk5b1pESCtMRkFwUjNTWWViU2RCSk51?=
 =?utf-8?B?UnI5ejM5am9HVTBkSUNYWWxjVUpQTWlYYXg0NWhQQUdpNkJyVTZxVjZmaS9L?=
 =?utf-8?B?dXpxZmNEeml1UVRMa1lxVWxmRVRtSWVmWXJ2YXcvOTNES2EyNEQ0TEhqWkxD?=
 =?utf-8?B?OVZhM2wzRTE1eFlqeTYxZzY0WUhKUXl2UTR2MFhTYmw4UU1xMVFVTDE5Y3Qw?=
 =?utf-8?B?L0dUcElGenNuYXFUbWdRaGQ1NzdaY1ZyOFRDQmpvdDNHY2VVQTR0eG9YMjIy?=
 =?utf-8?B?OGhuaUhha29KS0tMRHhXUUk1REpPL1VnUHBWWm43ZWowaG90bXgrL1BYNHl2?=
 =?utf-8?B?dFlEUFREY3B2ajZXcExsSUdMR2RuYWJOMFdzeXZMUXFpZWtTWWRkKzZHZUow?=
 =?utf-8?Q?HopoH8z4VzDWe9r0=3D?=
X-Exchange-RoutingPolicyChecked: azWpBhsT8QOMp9NNITNqkt+5lGO7HxEX3UobJMtrNtqeiqd+xhGLcHSX7G04SWvQHGSgkD7uSVd9q6pvEx1+mygplxoiaCWj3U06/r3/MOGzKlgRHu/nm2Z9ECjMhdda0zhaaYJRyctoWnLteD/rcPKARtZXRnkflOmKmfGWdRHeUxzqH7xIXkbvEubNeEMkp5GacmytNy78npNNFvQF9p9T/qltIZFYFhGg/0klUdqTf/2F9OPBg2uN2f3LECBF5tagR9ECdy4r/pynmHrW1UbMrFA6pNNrzlnGNIr1KTlzwWH+c6wviBAxZc8xe8cISxuT9W87cN3k6iAdWDoP6w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 872a3a72-565c-42cd-bc92-08df5c345bd8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:53:26.0465 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZyFJvUjx4paHPALEOmSH8cJ+0n1ckauDRHO82X4yGFjQhBXfTHjiaFolEfwD7j8fFEuSkD9XuRn3aUaxGFEhRglraaSoWjX71vEk08EuPMk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4975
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On Thu Dec 10, 2026 at 9:22 AM CET, Krzysztof Karas wrote:
> Hi Sebastian,
>
> [...]
>
>> -static uint64_t pmu_read_multi(int fd, unsigned int num, uint64_t *val)
>> -{
>> -	uint64_t buf[2 + num];
>> -	unsigned int i;
>> -	ssize_t len;
>> -
>> -	memset(buf, 0, sizeof(buf));
>> -
>> -	len =3D read(fd, buf, sizeof(buf));
>> -	assert(len =3D=3D sizeof(buf));
>> -
>> -	for (i =3D 0; i < num; i++)
>> -		val[i] =3D buf[2 + i];
>> -
>> -	return buf[1];
>> -}
>> -
>>  void xe_pmu_sample(const void *obj, int index)
>>  {
>>  	struct xe_gputop *ptr =3D ((struct xe_gputop *)obj) + index;
>>  	struct xe_pmu_device *engines =3D ptr->pmu_device_obj;
>> -	const int num_val =3D engines->num_counters;
>> -	uint64_t val[2 + num_val];
>> +	const unsigned int num_val =3D engines->num_counters;
>> +	uint64_t *val;
> Are dynamic allocation and 'unsigned' keywords here just
> preference? Or did compiler/checkpatch complain when they were
> left in their previous version?
Neither the compiler nor checkpatch complained, so it is preference,
but there are reasons behind both changes

num_counters is an uint in struct xe_pmu_device and
igt_gputop_read_multi() takes uint num, so a signed num_val is an
implicit conversion

I avoid VLAs, and the caller only needs num_val values now that the
helper owns the header buffer, Its clener that way.

--=20
Best regards,
Sebastian

