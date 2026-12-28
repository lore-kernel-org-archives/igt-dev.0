Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A287E606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 15:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mhVBqcX+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45B7810E32C;
	Mon, 28 Dec 2026 15:56:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAB0E10E32C
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 15:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798473325; x=1830009325;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=uKLbh6Tkf/vn+FyIeZsnhEH8LqKT2g5EZQNXKfxoens=;
 b=mhVBqcX+AAv2eJdLYOOoMCXK+hnvpKsZZU8ppbGPmaEr46PSwNFxl+2C
 lxDKc0gKDKpZpDXXrnpqLGVZsuFK0YrORYTvOX8xqjhQS+tYutvzdVfoE
 zcQM9OelU+IFWiXLE3Cd/SjBDaGh2WLIoCf2s711xBZeOn4o7NDGnHkJH
 TD4zLm14twIiZ/u3VIdPqGMptPUpl6z1b2ew24VOijmBBzoPKETWDHJ0E
 xzXhFzaBz44/NhzRsq1BnN1eiwsKg35i3SXcWOZHkY68RiUgmv7PZg9Ma
 tPiWMvzNvDy83ZUmBjelI0zo2InymwCxsOlyhlJoLUnNWe+L2LYwcfij8 A==;
X-CSE-ConnectionGUID: xphc/5ctQrW9UjODjrFKig==
X-CSE-MsgGUID: CP/V45J1QAGGkGwVqLn16Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7473079"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7473079"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 07:55:24 -0800
X-CSE-ConnectionGUID: +20oYwHUQXit6ev8ztTf9w==
X-CSE-MsgGUID: xSIc/BSwSqiZYxkXTj7vhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20582009"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 07:55:24 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 07:55:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 07:55:23 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.66)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 07:55:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rGPxF42GVhBdchjSPWByVKhkSI/G66a/siZCg/yXJKyx6jgjnV+oxH4QR8T4M1z4mLS1uonmorMeJtqbuFX0TH2h7GynkFgmj9lv8JWdnlZ+sEc2OucCF4Q9KDYDhHMWBi/htk9x25YPFvmuNAtG6Ry3LMYZUZHpTxATwQ5wvkdf9SBItpR1nWbZgmC8LrGbAyqHJ58nXsAE+ZVv++5DouydsHUTbG8LItD9j6yznvAV5DsMK+8jpz4sCzEYJluk/Y1uB+OdRTTf0pMwOGAeHPNGemYzRUpedT8s2FNkc/i2X42lQVwSvHngXFKfASqfg8CI2yb420f5KXMTtMh/2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uKLbh6Tkf/vn+FyIeZsnhEH8LqKT2g5EZQNXKfxoens=;
 b=wPk2CGefhpGO+A9vwYDnxNrXnupC76zf77vm/SAS6ip9X18Ffj34FxTqICuAHxZkE6sWFtwZEvRkSrHS4+6+A8QNiKGxvqiKOqgRJJf2x7NOEZo7n0XYWSo8tmnIxDKKbDvppTyyc33LKTuGs9UfBI8LGkFctoVkBIlZvY9ibKJHhXllSqKFMVDJLYvLukX7DjgZInX1bBZTbicErkbEZlE0wIbNf2ZB43O+dEg1ZG9UilM6dRN9RPwf5xvmeCPGrdMXGVGYqGr+FviaJeFc2YwMuA+P1ygiTCvA9tS7mnhJ3bNPX7Eyo6IvrZD/916Aty4QEg8t1w2s87H6rs4W+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MN2PR11MB4757.namprd11.prod.outlook.com (2603:10b6:208:26b::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Mon, 28 Dec
 2026 15:55:20 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 15:55:20 +0000
Date: Mon, 28 Dec 2026 16:55:16 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 8/9] tests/intel/xe_sriov_vgpu_profiles: Add
 profile selection failure tests
Message-ID: <20261228155516.pnguezvk34bil5b7@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-9-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-9-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: DUZPR01CA0001.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MN2PR11MB4757:EE_
X-MS-Office365-Filtering-Correlation-Id: 79501c2b-b34a-4a18-235d-08df64faf9bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: OfRlnRaTedrZSevVtNmRljQE31wIe0dyOAMhNHrK73xMOQcFBLBt34UnmKsG1U+C/7CLcUb9wzSjRxrv/zmJuEc30q++2XlN9EDN8a+tzMaI/D3RtBVV9IXSHLMWacFiJWokz1DadmOVkoRlnhcC47oK5e5nVZuPMn5LP98goTaAUMOU1XoMjCxLkDDkpVDJwV+PVYcf3r29elZYH3JWsEExWdKledKFFlE/Vy+Wj/y/WDw9Ji2mxNsO34oOhgh7mHPuk7HizjfImoe3dHAsmb0xznhzzSNwZ08FNVUxFUBvaUf+EDQnAqhN6aAP1U1AxzEcYnywa4zr3LgHRkinLnZxCSPWUQCJWoVh9OtmjdcRPpb0UCycNOvqrixTKn+GrINg7+0j0lYfYLjAQMiWPeSYz4dVyrHJydjwXFZrxxndIPXBbKUxp7ETmKojrhNDT5qqMMhuuIkM3zfJrvD+F3wvlFlrpmeTsndCZpYWnVGoCmuKJ1uHAUWuKvOMyv/tH8CIn6tHJ2GohodLpXmVqpS4ApKm/GBlIp6WihQJHkhQdwnAqC0AI60yz4EUahp8GMOz6SG79X4wq7p4RpHZBJI6sN6O6ZF+7VEIVcSfxQThmUjIxVZyMa6CxU1MrfNRq4Gu77bhD7IMlgW+Jl7FJFnk+8JLyL+cPcyyLhGOoYk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a3k0RzdwODJ0bFBTQ1ViNG9LOTJoZUtvZVhZQWh6NVNvaXFYSVNYbGc3dGdJ?=
 =?utf-8?B?czBLUnM3bW9nT0ZJbDRnMFpwdnZBa1U2eEtlTWZOVncyU3lmQWoxVmhRbUlS?=
 =?utf-8?B?RVFtUUUvdHN6NWJmY2VkTnhFSGEyMkV6MVh1MVd4TkdSbC9LT2g1NGdYRlJI?=
 =?utf-8?B?a2p0bmk5U1hOTjY2L1lSNGx3dTQrejBGYmVJUkxBWHcwRWRYaEdYWGpneG85?=
 =?utf-8?B?a29mSW8vaEwxMnhJRk83VkM4Smx5bEJxUVAvN3p3YUJxeDd6ZnJ3RzE3RmJl?=
 =?utf-8?B?WlkvRHRpRm1RRSsvQlE0V1ZJZ0xzeE8wakRTTFJGNUl3TWRYRGg0ZXFXQ09x?=
 =?utf-8?B?N0wxWGhDTzEzcmp6Q0VVblRWeDBzSStaVHRIdzJiRXVpeDk0SE4vbXdnMEVE?=
 =?utf-8?B?bzZoK3dtUThFR1dLellKczdmU2QzOU03eXN2RmkvTHNJVFFSb2s4SjV0L2tz?=
 =?utf-8?B?ckFrOXRJdGs2TUE1WDZDU3R4cENZOUp3a09ObllHbmgrNnZCaTdsZUFybkFl?=
 =?utf-8?B?ZWxOb2tBa1hlMFpoK291OXhZYTd2OWozZ2pwQ2JTOCtnVHZzZll1WllXcElr?=
 =?utf-8?B?L3gyK1o1UUV3VGkyUXA3YmhMVGFWY0szd2tmalNjTnA5NmxQUEY0VlNucVdp?=
 =?utf-8?B?K29NaUNlRlZ6WDkvdlc2ZHN6eTEwaE5SL21NWitsVGxWZHg3ZnVwaloxdmVv?=
 =?utf-8?B?SnFIZFBOMkp6Vk1NQTR3RGVycEZtU2t3RUV5dFRGb2h2ZFh3bDArT3VPVE0v?=
 =?utf-8?B?a0gwZW9LNnlWS1hTMVhwdElJWDdDWkVvamNKaE1NRjIzc0Y4a3Znc2hKVURw?=
 =?utf-8?B?RUwydC9XZ0gwR2hkRnIxTTJVblFKRmJ4bDkyTmJMbzE1SHc5cXdUVC9xMTE5?=
 =?utf-8?B?UXhTWFBibHRZcHV0bGtOMnZKVUNmRFJjK3RuYk1Ea3psM0E5dkpYNVR2S2JE?=
 =?utf-8?B?b0c4dFhDd2R0WGR4QzI0RTJVMW11K0U4ZytpMnBDOGkyMmRVZzZ4STBvb1dE?=
 =?utf-8?B?L2NwdUJab2NudFVlZCswY3RJUlA2Yi9zcGMrU2poWHFwODEwUWx2d3Zhbk4x?=
 =?utf-8?B?RGV4RTlibjJpQ0o1SlhWelRtTEtJREZMNWdScEo1WEdOd0JqTTR2TXRyTE1G?=
 =?utf-8?B?S25BajFrK21ua1JUc0c1MkZ3Z1pNL3hzSll3N25sbC83KytsZlpwSmNqNlhD?=
 =?utf-8?B?YTVrK0E0ajBGN3dZa0dyUmxhTFpZRis2b2hMWTlGYm5kQXE2YjBGTE54TG5a?=
 =?utf-8?B?aGdrZTE3czVFMENpWGtvbnJveGJZSzNYT09qYTZGMFkvV1hJM1MzYXhjRWht?=
 =?utf-8?B?NVNsaWVFTmRYUHV2YXUxSUgwNy9WOUdnKzIvRnpXR2VObHpGZmRPQWEzWFp4?=
 =?utf-8?B?ajh5Slcvb3pmejBMdlQvUlZxZFBLU2RWMTJkRGo3aEZWOWNxNkkzeWRtRFo0?=
 =?utf-8?B?RnhZTlhvZXFMT09kbGRiU2RvT01GTHNIdXk4WVhDM2xSOXZ2dXBSZ0dGUmxD?=
 =?utf-8?B?T3ZiSDBvWkZyc3ZsYTFJMXNyc2VTWnE1dzNDaVlnNHBTTHNaeE9VOXM0QXFu?=
 =?utf-8?B?dHd4VWFHVHFhOUlYSlN3VUR1WUxienFWbFoxK1RrTit5SmpCUU9aZTN3QWs4?=
 =?utf-8?B?bHVUK1RqSllNZUYxTHUyQk1hazBzZEZaVGFJcnpjNTFHS3VGelJMaDJPWnRh?=
 =?utf-8?B?TkRPeHJUZ3E4bmZzcTNIeENITnQwTnJQYm1TY0xWMXJrZUQzQndhT25Bd1JP?=
 =?utf-8?B?bzRPWFczZWh1V0xkeDRoY3NHTThXSDdXMXdsYUYxZEFERW04NlZSb01lOGtq?=
 =?utf-8?B?Mm0ydUFqZmFYRC83VVpwY2VNUXZ4cFJTVlRXR2Y1TXVRb3NTL3FEUlBkMEx6?=
 =?utf-8?B?eldNZkRBVDdvZ2ZXc3JyU3RZVUNacXJmTjVMMy8xdEp3aHY1T0NQcm9OQnVI?=
 =?utf-8?B?T1phMmlYN3BSWklkQWRyVnBFOUlvWWpqTlhPR2sxT05Ddm0xQzlCM3V4TmZw?=
 =?utf-8?B?aGxlVmJMVmhiK1M2YjVZbFI4V3FXVXhUemVxRUNsV0hXb0pwL0lKZHM3ZGt4?=
 =?utf-8?B?R3R1c2FyWkpyR3EyNEluL3pVYnZOc0JSZi9SakkwRmd2a2JIRXdYWUczR0Vi?=
 =?utf-8?B?L2E0cC9nQXVGK0ZwTmJCeGdhNWZ0V05JWVYzWFVlTjdPK2xxRlYvQ050dlZ0?=
 =?utf-8?B?aGw0OHBwUHFFWWR3VjVkbWM1cjBZNmUxd1JUZHZ0Q0g2aUxyUzNjUDhzWSsy?=
 =?utf-8?B?ellFVGpYSGlMdG1jdS9wMTdWMXp6bGNpWTRmeFFNUGNWNURWblliVlNsRmxX?=
 =?utf-8?B?T2VEZnhRMm9RWkxUd0ZaSlB0Nnk2Qk5tcXJZaVowQVNLSDlBTmVOR0RJbzNk?=
 =?utf-8?Q?4yz42ynBc4yaEkfo=3D?=
X-Exchange-RoutingPolicyChecked: NERZVuZAtHmK4CQe4fEkCcgIOEnmvk60y6Ticix2c+nt49KXpGblRqMsbFMLGMznGjyZSyrPFRgwAhvuvk/LlthUyMBZ171PjK1NNhacA0VAq7SeDtN+hjmCKF/NXT8mcs3gZjhJ6Tbb8b+3BbPj06yLCh5gMx62S9lS3crtTdGOLicYUHKuiCcMHJTEwAreBUN0mPmi6p1RZ0MOjDH1HnQcitRuLzopfhUrOd/TAIlLOdMpd/JI/kM6eSk2OXaHS297uWGaPpZ4kfpV9HGnS2vnKWDfikATVAEWuujo2AeXsgB63hhsdrXvYceikSowzxQQsCNI/I3p378F2xfKpw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 79501c2b-b34a-4a18-235d-08df64faf9bd
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 15:55:20.5983 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MGff1CSaOzymnSJfqaZt1xtRMY9X++HUtTJY6iFFcD5bSznB9uNwHs3RHxNBcT29xBpVB5uv9wifGbA9+Al5skMJav6Fq3IF6Cc8lHMbNoQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4757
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:33 +0100]:
> Add tests for the failures of the VGPU profile selection that can only
> be detected when the VFs are provisioned:
> 
>  - a profile that needs more GGTT, VRAM, contexts or doorbells than the
>    device has is rejected and doesn't leave any partial configuration,
>    so the auto-provisioning still works
>  - a profile can't be selected while enabling VFs is locked down
> 
> The oversize profiles are valid from the blob point of view, and are
> imported successfully.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 111 +++++++++++++++++++++++++++
>  1 file changed, 111 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index 603738133..487b5c44e 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -1134,6 +1134,94 @@ static void profile_enable_disable_cycles(int pf)
>  	}
>  }
>  
> +/**
> + * SUBTEST: select-oversize-profile
> + * Description: Verify that VGPU profile requiring more resources than
> + *		available is rejected when selected, and leaves clean state
> + */
> +static void select_oversize_profile(int pf, enum xe_sriov_shared_res res)
> +{
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_profile_def good;
> +	const char *name = "igt_oversize";
> +	int ret, expected;
> +
> +	reset_state(pf);
> +
> +	init_provision_def(pf, &good, PROFILE_1VF, 1, false);
> +	init_def(&def, name, 1);
> +	def.vf.ggtt_size = good.vf.ggtt_size;
> +	def.vf.vram_size = good.vf.vram_size;
> +	def.vf.num_ctxs = good.vf.num_ctxs;
> +	def.vf.num_dbs = good.vf.num_dbs;
> +	/* the driver checks GGTT and VRAM sizes upfront, other resources fail later */
> +	expected = ERR_ANY;
> +	switch (res) {
> +	case XE_SRIOV_SHARED_RES_GGTT:
> +		def.vf.ggtt_size = 4ull * SZ_1G;
> +		expected = -E2BIG;
> +		break;
> +	case XE_SRIOV_SHARED_RES_LMEM:
> +		def.vf.vram_size = (uint64_t)SZ_1G << 20; /* 1 PiB */
> +		expected = -E2BIG;
> +		break;

As the comment says, for GGTT and LMEM this only tests
pf_check_profile_sizes(), which fails before anything is allocated. The
rollback of a partial GGTT/LMEM allocation isn't tested. A size that
passes the upfront check but can't be allocated would cover it, e.g. a
GGTT size of GUC_GGTT_TOP / num_vfs (the PF already uses part of the
GGTT), or VRAM close to the total usable size. Maybe as extra dynamic
cases next to the -E2BIG ones?

> +	case XE_SRIOV_SHARED_RES_CONTEXTS:
> +		def.vf.num_ctxs = UINT32_MAX;
> +		break;
> +	case XE_SRIOV_SHARED_RES_DOORBELLS:
> +		def.vf.num_dbs = UINT32_MAX;
> +		break;
> +	}
> +	import_def(pf, &def, 1);
> +
> +	ret = __xe_sriov_pf_provisioning_mode_set(pf, name);
> +	if (expected == ERR_ANY)
> +		igt_assert_lt(ret, 0);
> +	else
> +		igt_assert_eq(ret, expected);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, name));
> +
> +	/* no leftovers, auto-provisioning still works */
> +	igt_sriov_enable_vfs(pf, 1);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 1);
> +	igt_sriov_disable_vfs(pf);
> +}
> +
> +/**
> + * SUBTEST: select-refused-during-lockdown
> + * Description: Verify that VGPU profile can't be selected while VFs enabling
> + *		is locked down
> + */
> +static void select_refused_during_lockdown(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	int dirfd, fd;
> +
> +	igt_require(igt_debugfs_exists(pf, "sriov/lockdown_vfs_enabling", O_RDONLY));
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	/* the lockdown lasts as long as the file is open */
> +	fd = openat(dirfd, "sriov/lockdown_vfs_enabling", O_RDONLY);
> +	close(dirfd);
> +	igt_assert_fd(fd);
> +
> +	igt_assert_lt(__xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF), 0);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	close(fd);

If any of these asserts fails, we longjmp out of the subtest and fd is
never closed, so VFs enabling stays locked down for all remaining
subtests and the final fixture, and one failure turns into many. Please
collect the results first, close the fd, and assert after that.

Also the error is well defined here: xe_guard_arm() returns -EPERM when
the exclusive mode is requested during the lockdown, and it's passed up
unchanged. So something like:

	ret = __xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
	num_vfs = igt_sriov_get_enabled_vfs(pf);
	close(fd);

	igt_assert_eq(ret, -EPERM);
	igt_assert_eq(num_vfs, 0);
	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);

One more failure case that could fit in this patch: switching from an
active PROFILE_MULTI to a profile that fails (like igt_oversize). Here
xe_pci_sriov_reconfigure() first disables the running VFs, so the test
would check that we end up in "auto" with no VFs and no leftovers, and
not still in the old profile mode.

Thanks,
Piotr

> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	assert_profile_applied(pf, &defs[0]);
> +	igt_sriov_disable_vfs(pf);
> +}
> +
>  static bool extended_scope;
>  
>  static int opts_handler(int opt, int opt_index, void *data)
> @@ -1306,6 +1394,29 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
>  	igt_subtest("profile-enable-disable-cycles")
>  		profile_enable_disable_cycles(pf);
>  
> +	igt_describe("Verify that VGPU profile requiring more resources than available is "
> +		     "rejected when selected, and leaves clean state");
> +	igt_subtest_with_dynamic("select-oversize-profile") {
> +		enum xe_sriov_shared_res res;
> +		unsigned int done = 0, gt;
> +
> +		/* provisionable depends on the GT, but we want each resource just once */
> +		xe_for_each_gt(pf, gt) {
> +			xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +				if (done & BIT(res))
> +					continue;
> +				done |= BIT(res);
> +
> +				igt_dynamic(xe_sriov_shared_res_to_string(res))
> +					select_oversize_profile(pf, res);
> +			}
> +		}
> +	}
> +
> +	igt_describe("Verify that VGPU profile can't be selected while VFs enabling is locked down");
> +	igt_subtest("select-refused-during-lockdown")
> +		select_refused_during_lockdown(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
