Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F8F606A335
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 15:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=YfcLsPJb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0720610F1CE;
	Mon,  7 Dec 2026 15:35:53 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDBCD10F40E
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 15:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=a0FZwYWk0Tcgr4UO3hesLRk4+4IvjEUGwn1Vk/bno+4=; t=1796657648; x=2112017648; 
 b=YfcLsPJbAtJ+1SIzvCh9BJXt8r9vxdRvpBvCqK9/RG+tjgGf1NKZ6+kWsNzkxPno9uNVdcACHDa
 Ir+IU8oGxv2l2rqTKGnPjz/JHUxjLHQrsf/qmG8NIVZbLLSx5jmJTDJSoMTtqkww7QgMOo9e2a9x0
 +XPAjqnCeccoA87x0FEaGrcmDs1YFvMqUy1o4pyMfTnAMMQyJ01moY7HQyqTAfUoHIx3vgFUggD33
 nqER5UQN4bNJLamnebpgiMfm50JJQGoNi+w7aC+gyYFIkrvsNvyzrkGxFT78U5v6FqaXs7wtP0Kij
 K6PBVOsHtGT9eDYDATkLQydeuHjwyeD4eFAw==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xaaj9-000000035ZT-01q3; Mon, 07 Dec 2026 16:34:07 +0100
Message-ID: <654f2125-06b5-49bf-8522-bcbe38e04eb3@igalia.com>
Date: Mon, 7 Dec 2026 15:34:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
To: "Francis, David" <David.Francis@amd.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
References: <20261023145032.22650-1-tvrtko.ursulin@igalia.com>
 <20261023145032.22650-10-tvrtko.ursulin@igalia.com>
 <CHAPR12MB9992477F53434773613014595FEF572@CHAPR12MB999247.namprd12.prod.outlook.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <CHAPR12MB9992477F53434773613014595FEF572@CHAPR12MB999247.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 07/12/2026 15:18, Francis, David wrote:
>> +       const unsigned int timeout = 10;
> Could this be moved to a define outside the function
> for better visibility?

It could but it only applies to that one test so I don't see the 
attractiveness.

static const unsigned int busy_client_timeout = 10;

static void busy_client(..)
{

Like this okay for you?

Tvrtko

> ________________________________________
> From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Sent: Friday, October 23, 2026 10:50 AM
> To: igt-dev@lists.freedesktop.org
> Cc: Francis, David; Tvrtko Ursulin
> Subject: [PATCH i-g-t 09/10] tests/amd/criu: Add a busy client test
> 
> Add a test which checks whether a client which is constantly submitting
> no-op jobs can be checkpointed and restored undisturbed.
> 
> Contrary to previous tests it requires the checkpointing to be started
> within a ten second window from executing the test.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>   tests/amdgpu/amd_criu.c | 57 +++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 57 insertions(+)
> 
> diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
> index 5596b7dac4fa..490661dd4f22 100644
> --- a/tests/amdgpu/amd_criu.c
> +++ b/tests/amdgpu/amd_criu.c
> @@ -220,6 +220,59 @@ static void context_rename(amdgpu_device_handle dev)
>          igt_assert_eq(ret, 0);
>   }
> 
> +static void busy_client(amdgpu_device_handle dev)
> +{
> +       struct amdgpu_cs_fence fence_status = {
> +               .ip_type = AMDGPU_HW_IP_DMA,
> +       };
> +       struct amdgpu_cs_ib_info ib = {};
> +       struct amdgpu_cs_request cs = {};
> +       const unsigned int timeout = 10;
> +       amdgpu_context_handle context;
> +       amdgpu_bo_handle ib_handle;
> +       amdgpu_va_handle va_handle;
> +       uint32_t *ib_cpu, expired;
> +       uint64_t ib_mc;
> +       int ret;
> +
> +       ret = amdgpu_cs_ctx_create(dev, &context);
> +       igt_assert_eq(ret, 0);
> +       fence_status.context = context;
> +
> +       ret = amdgpu_bo_alloc_and_map(dev, 4096, 4096,
> +                                     AMDGPU_GEM_DOMAIN_GTT,
> +                                     AMDGPU_GEM_CREATE_VM_ALWAYS_VALID,
> +                                     &ib_handle, (void **)&ib_cpu,
> +                                     &ib_mc, &va_handle);
> +       igt_assert_eq(ret, 0);
> +
> +       *ib_cpu = SDMA_NOP;
> +
> +       ib.ib_mc_address = ib_mc;
> +       ib.size = 1;
> +
> +       cs.ip_type = AMDGPU_HW_IP_DMA;
> +       cs.number_of_ibs = 1;
> +       cs.ibs = &ib;
> +
> +       igt_info("Start checkpointing within %u seconds...\n", timeout);
> +       igt_until_timeout(timeout) {
> +               ret = amdgpu_cs_submit(context, 0, &cs, 1);
> +               igt_assert_eq(ret, 0);
> +               fence_status.fence = cs.seq_no;
> +       }
> +
> +       ret = amdgpu_cs_query_fence_status(&fence_status,
> +                                          AMDGPU_TIMEOUT_INFINITE, 0,
> +                                          &expired);
> +       igt_assert_eq(ret, 0);
> +       igt_assert_eq(expired, 1);
> +
> +       ret = amdgpu_cs_ctx_free(context);
> +       igt_assert_eq(ret, 0);
> +
> +       amdgpu_bo_unmap_and_free(ib_handle, va_handle, ib_mc, 4096);
> +}
> 
>   int igt_main()
>   {
> @@ -284,6 +337,10 @@ int igt_main()
>          igt_subtest("context-rename")
>                  context_rename(dev);
> 
> +       igt_describe("Busy client test");
> +       igt_subtest("busy-client")
> +               busy_client(dev);
> +
>          igt_fixture() {
>                  amdgpu_device_deinitialize(dev);
>                  drm_close_driver(fd);
> --
> 2.56.0
> 

