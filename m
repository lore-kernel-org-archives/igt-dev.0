Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF9D606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 05:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ewMikTxl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94A6810E127;
	Mon, 14 Dec 2026 05:04:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47F7F10E127
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 05:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797224591; x=1828760591;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=sPjZqER87O9dc8Q6lGUi2YfSqBZOn2xcXD9qiEgrU+Q=;
 b=ewMikTxlfCj0H22MHxMq6BtyQiC8gk3OpXDRwe3ecownIw0Uqp/pNsoK
 eywj+rReAEsA8tc5k8EUH0uQ8FDBznj7h+PlhlJKRirye4OtUjZB7YJib
 1Dyjx8f6M6jDsRbyoPEQJWnqB3QrCJNj+/PBzI46SAmcTB96AFn0cpM8O
 Bsc3NNyu/rELJ8UcHyesaVJUNWZ1eh0I39LFuQc58vz9TrH2cHWbIuAww
 iAnGKx03sz2DsuoJsI3ouFLI3t9V1SNkP4q5kN3CZSBLEx/geiXUFKi6U
 e4sODDN9IcUINaIjkIwHME7IGh0bo1CS/ihaVmWytE82tWAjvtsyjwPeu g==;
X-CSE-ConnectionGUID: fQ+BoTa6RN69alW3e5RX8w==
X-CSE-MsgGUID: PbFCEJy2TAmq1Rb1gQtc+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="986220"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="986220"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:03:10 -0800
X-CSE-ConnectionGUID: fcexaZ2xTlyzlC3KOL2Ftg==
X-CSE-MsgGUID: O0qGf2CEScCn5X3IP3boPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16304145"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:03:09 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:03:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 21:03:09 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.6) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 21:03:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tiPw9/EvAVAApDBTZnLSz6645nE0keoXs2Xu35E0OE7slkLXtIp6zYy1hjWRyBm04qUBHW8ZqILDH8LKP7a14tjycWjkK5YmG2n5X4bayYvsyKrmPbRc46xuZBUNajRJUrifZjzT86xFV3YSU1aF7S7AcBgyuj/1+AdzPqMQKosHvkLI+ARbHZ77PlS8+APNDH38Sah35Dt0zU5dqg4rMHyrlqI24J7kK+czVmOtZUJId/d7wVP8YlBNclCkFJ39ZXY9wWqJ3p6yq8I4Vpzqi3RsIvc2m+rKP+oyJmwf9btrf08kT9GYye8RqNDupi86EznwY1P0VnJVCKcWe+McYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5xgxJd28oZ3rEOdUfJpZo1k0sqrehly4xh0nryjbDdg=;
 b=aOtsK+Fe7qf+q8VYjurLhoC0HFeTxtxD1QlecKMFs5SRAyEAcqa2qN8qy3UpKUf/hRuAG+lrDNampmAACqyK9A4K0ZS3THEJTrBTpA2dlbKvFrWTbbz/JxxLaZb+WpuHXkjM+XGRAZ3zhhh5ACXXfBn4vA/nszD5iM/geqzCHkjS0GyTroRgSHBO+BqbZ6kowx8g9RvpDkKHqtnF7bdHQk7sAMo9xHEM18fnYZG5xsZj7WPFPFt3zKfgs/rpqrEbyKzIP3xRnbF/TabfPmLCDvFSWFp2k/tBqemdqc00R3yU21pekkidkn4qEenpRejZjZ3w3V5DiQlp9tAK/IsndQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB569431.namprd11.prod.outlook.com
 (2603:10b6:806:53f::5) by LV8PR11MB8485.namprd11.prod.outlook.com
 (2603:10b6:408:1e6::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 05:03:00 +0000
Received: from SA3PR11MB569431.namprd11.prod.outlook.com
 ([fe80::36f0:fe31:ac43:ae77]) by SA3PR11MB569431.namprd11.prod.outlook.com
 ([fe80::36f0:fe31:ac43:ae77%7]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 05:03:00 +0000
Message-ID: <7d473a69-f8e0-4a95-b827-5b9ac361be20@intel.com>
Date: Mon, 14 Dec 2026 10:32:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] lib/pciids: sync with kernel commit 9df918656244
To: "himanshu.girotra@intel.com" <himanshu.girotra@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
References: <20261213053801.348757-1-himanshu.girotra@intel.com>
Content-Language: en-US
From: "Sharma, Nishit" <nishit.sharma@intel.com>
In-Reply-To: <20261213053801.348757-1-himanshu.girotra@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0274.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::14) To SA3PR11MB569431.namprd11.prod.outlook.com
 (2603:10b6:806:53f::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR11MB569431:EE_|LV8PR11MB8485:EE_
X-MS-Office365-Filtering-Correlation-Id: 94dd2ccf-4b91-4efe-8b44-08df599f8654
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: XLSk/Jkz7RiIWuouo3MEUU+1r5NYxZWdxTEb2rlHFF7tZApUTuiGj1ErVn0G0auMyyHRJVE2xsO78V88KGCeRt5RS1j8sea6rxwRiCYbVKL+j495TJ/EJZ4RTbMmWMdZuLB8um2e5q1p0Kut1SjRWjIdGBstAbHz2y/NKjssEXHiGAkwcoarcXmerlqoG+JdGaMvF4JK//9/x4XVBYrUaIKqw+NCanQR9YHmv/pTr49kvvHgeLdiKu3M3lTzMoPWkN9DeEVZqWUXaB6aOwz+ZPPB/5oWjiwTRcCTZyH+ljxf4QUcwwMpRqRpxraCvPWd3jlylXiDnuOBg0Jv0bbRyl+x1AknDb7Yo2MLa6vzMscO5TeRd2h9EnlXkrN/O+jpr1IccVSRAkYaT4bPI9SKM7HDMzOsuCi2G4zE9DIbJ+NlhLPAqCnXnh47+WC56AwWs4TAAjrrhke+x/+Uu3CS3Am8ESjaFMDbUxb7Um9ceu2Erku9fVULrxsTzUiZubKci88XFz6R/KDNfUGBmlry4QU27u5nHDFuWGUGFgDKUtgfGst/1ghVR89pG0A2KlGsWoTT1qL3hE/o3p2OL8tMHmP8eG7bc+c6JCh3asiAjyIocdYIw1OQj0UWNBk1JNT+4QDVT3M+CF1ndnr6Uq9Cp5fDvVbFGYjjsPe64AZB9nQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR11MB569431.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0FQU3FBaEdQZEZDOW5pdjZDUWI0RUlNcTUwSlRuUWdCbWl3TW1FMlc3cThO?=
 =?utf-8?B?TVMrbnkxZ0Q4ckp1WEh1S0dvd3MvTEhTQTVwSHJRWDEvUkJzWTFmQ0tNVW5z?=
 =?utf-8?B?ODB3TWxqVlZmZXhyOW5SNGhkWG40OEtLdjBHOUt6UDI1S2xjQ1lXTDRUeG85?=
 =?utf-8?B?d3JGVGhHWWUzNHF5OVdiekQ0WExjUllRQ1NXMW5QV1o2TGx0aVR0NXZucEtL?=
 =?utf-8?B?WCtjYjNtNkRvek5PcS9wRnYwa0FxczNocTc4KzUrYkdLWWV0Wk9NdFZBWnRy?=
 =?utf-8?B?VERsZ1g2MkNBR3VkWEQ5Q05NbGZaSjJSTXRIVmFueFJMeVJzbkVtR1dYUUUy?=
 =?utf-8?B?dW9SaXM5aUlnR3F2NlhGVHpKL0tqY3NkS0FTNDJKN1gxZUxWd2NOdGZVWUJ4?=
 =?utf-8?B?eE1TS29qR0E0dDJzNm8wTzlVV1JWQnRiQUNtYVZQcWJ5OEw5OElwVkRWaGgy?=
 =?utf-8?B?eU1zdmpOeTRxUEVqdnFIYVJYUVZlOGlNNmtsaDZGbFFwOFludGliMDNzZjBZ?=
 =?utf-8?B?dENPL3p0ckFlWVdhc0ljYkZxZjMxSk9KL2E1OUpNd2Q4bDFMei9FamYvVUlj?=
 =?utf-8?B?NitHOGppaFJFOE5RQlhSQlNhanc5NnhBWGdOMkpTTmp0YnhFTDB6Q2pkSW9i?=
 =?utf-8?B?RTB4SHNIeDFzUmM0OEQxU25tckRHQXA0SmFodURJNXJoNEFGRSsxdHJPdGxk?=
 =?utf-8?B?Vy96WHZjTnhRVnR1VkpkRjlxTS8xdFQ0ZWdrMnF2V0FWYVlMODE3OHZWV1Ey?=
 =?utf-8?B?Q3pmS3A1ZXpNdnpFbk5sT29DRDU1ZDhWc1U4VG5yRTVWZ1luUjFMU3Y3L3Jt?=
 =?utf-8?B?MVRYSU9iRVg5TnFMZkE0b1hCUnZkbFB6OVJLN3hOS3QzUS84Zmk2U2hMTWow?=
 =?utf-8?B?aXgycWZwZVFxbFFHdlBTdDFJT21xdEVYMmtZS0JuR0I5c2NDSjA3b2JjWlZv?=
 =?utf-8?B?bkhKUFNZSlkzV1BxdDMvcXR6REtwc0t6Y0E1VER2bkp6cHcyOGlLUU5KVzFP?=
 =?utf-8?B?TzRyKzJoK0dtc0ZXZ2hxZC9hT0xlcWRwMG5WNXMxdEVoTlNyME1ZaGJrd3ha?=
 =?utf-8?B?SSs0cUF0MGlYdzVHTi9ZaFRFbGlnbW1ZUEUrbHFmQ3VSOVB3cExNZHI0QVoz?=
 =?utf-8?B?R2dIdGFLWDVzbm5WY0pzc2Mrb3FQN2NuVXh6ZTRxZzhUN1VXODdvWERIS0x1?=
 =?utf-8?B?ZXBUUXVtNnI5RzVKa3lneEhBTjg3TlVyQXNXbmZaWS93ci9mcDIwMGp3ZzVS?=
 =?utf-8?B?RXIrRjN2bkdKZ0o5VjJ0SjlkRGpRaFJkZndac21nTXdyN0s1VWxtMDJXYnZU?=
 =?utf-8?B?SmltNmxFcTc5TDRyRFNJMmNaZzlBbVVtWm5pTXdDV1NRN0E2SytjSGdIUE5X?=
 =?utf-8?B?eWNERm1jdUFnWnovK1Jtd3QyK0Jpc3JDS2U4UElHY3NnZVl0YzNSTjV0UnRG?=
 =?utf-8?B?SzMxTUhCdzAxVFdxUTlzOVhkd1NranhyYkJpekZDejJJbnY2L1RMSnQ3b3A5?=
 =?utf-8?B?ZndsbVpkdGc2RXFGWVVGVWp0dThwZjhUbGMwMzFNelpmZTYyNEZHUVova0tm?=
 =?utf-8?B?MTZmOXdUZVNJQXJ2djFyVGtHZ2dkdDNjczBqeDJzd0N4aWxTbXA4UzhWTVR2?=
 =?utf-8?B?SjFhZHIyRlZBVVhYZG1vOHVkdXBQem1vamt2aEU4ZnhaU0NZR1BOTGF5cjN1?=
 =?utf-8?B?YnN2UEVwVlMwblpDU0o1N3c1UDNuVFVjVjZWWktuSHFjYmZjMzBndkZhTWZB?=
 =?utf-8?B?RXhydHZtczZkQUltaVFEWkp4M2k4azExT0QxYW51c2x6MTY5QnNBR284OElh?=
 =?utf-8?B?cVE3bHFKS0k4aHV4bVNHaGxMSlRaSW05dGlEME5SZXIzVnpvZG81cWlnREdr?=
 =?utf-8?B?NlRLbDlnYndmS1JSblV6bTQ5d3o4aldqOHpRMzU4ZkRtM0lsU29BMmlHcFRW?=
 =?utf-8?B?d2U1S2d4MmdiZ2IwWTk2eXRuSmdEKzBJa0dwbjFyTVNWNTJtcTd4UGlwaUZJ?=
 =?utf-8?B?eGtXYXF3dmhiSlYrMmlFWldCeXFzdmJBNFZ4TnF1QlJVbWxsdFc2ZzJhRlpQ?=
 =?utf-8?B?eWpZZFlsZ09qbFFQekFWVWE4WmUxaSt4RW9aMXdubFdlWm9uUGE2a1JjR2lo?=
 =?utf-8?B?ZTNNdklMeFZiZFN0azh6ZXlYdk5NdmJFZW1nUHBIN08vOW5QdlJER0czYUJP?=
 =?utf-8?B?ZnEzV0lQODROOVBhRE1yd1R0Z1RLWlh3V1hwNXNxQlZneGlhSVBxWWZqbkpK?=
 =?utf-8?B?eE5MY1JNd1hReFd3Z2U0czR2cWFFNUMxbzZDdWlsU20yS0xHcWE5SmxOa3Vi?=
 =?utf-8?B?eENhKzlObGFRM2x2QituWVBJWTlic0dzQUFEdmxTZHVPbGRkU0ZxUT09?=
X-Exchange-RoutingPolicyChecked: TYDqkPf63JKDEeoyZ8KHehK6d7FqWfzMcZsKS6/0qBiQSeiuBB5Mc2MDeGMuS1F90v+nJOp7WuRHItsWok9DVDPT3+K1wcOtJ5fX98dceNyHYVPN9hedZbs3ixsFpH7fxJxBkGIJFYguyISi6Gvgp4t4j86pCuAetSIDliFNfYGwop6chW1W97JeFlrFSovEL1dcbqQhEQEVU2M1HTD8JpL/Sw1mIdTOpOzk3Eg35yQy/NOmz0mDAMBUhvkbhKuCvs/LgyF1qaoyF9H1U/Oh+OsHL8u2xWmwCRiz/OQWzDHG+KxpMITQ9UpWwiQZQIJGsUXpeKlhnglrK8GxyuFTcQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 94dd2ccf-4b91-4efe-8b44-08df599f8654
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB569431.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 05:03:00.1248 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NaB9bqgJUp194M/TPMHZb8Uq3d0NFTcmH1y67wBmhZsGRw3VpCybkYjf3FYg0wQ8er3HdKimDQAOO8U6t6s9PQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8485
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/13/2026 11:08 AM, himanshu.girotra@intel.com wrote:
> From: Himanshu Girotra <himanshu.girotra@intel.com>
>
> Synchronize PCI IDs with drm-next kernel up to 9df918656244,
> which includes the following changes:
>
> commit 9df918656244 ("drm/xe/nvlp: add new PCI ID")
>
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
> ---
>   lib/pciids.h | 1 +
>   1 file changed, 1 insertion(+)
>
> diff --git a/lib/pciids.h b/lib/pciids.h
> index ab02bef26..7d6bcba05 100644
> --- a/lib/pciids.h
> +++ b/lib/pciids.h
> @@ -914,6 +914,7 @@
>   
>   /* NVL-P */
>   #define INTEL_NVLP_IDS(MACRO__, ...) \
> +	MACRO__(0xD74F, ## __VA_ARGS__), \
>   	MACRO__(0xD750, ## __VA_ARGS__), \
>   	MACRO__(0xD751, ## __VA_ARGS__), \
>   	MACRO__(0xD752, ## __VA_ARGS__), \

LGTM:

Reviewed-by: Nishit Sharma <nishit.sharma@intel.com>

