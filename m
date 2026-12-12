Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23A9606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9Ar9MDr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97BBF10E1F8;
	Sat, 12 Dec 2026 18:12:51 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB92810E272
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:02 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so1478229f8f.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098461; x=1797703261; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3X8D/rSAqRr+1bq7NlfQhJuO7uMVD31Id0GMB5+87P4=;
 b=i9Ar9MDr0XyieZGx7KSim8IeTix/73K+SGubEvwtMdadPAJqKEX+vRf6e6lvA4wDJu
 tWFU+HcqO0mnBLHhJyUd4QxSV+qPLAWgn1NzZOrXWIC3LH8IYAje1QWjk2nrLSgSUST5
 aLRM56dawLI5Di9aNVeBuuBnjtYs7ATsU2fB0gzWOsg7YJJKIxedyHxBtKKcMrqE+wVt
 A2UskiYdTqcaw9qTQ0PA6gtbbK9wMvD/4ygIrIO/Exo1pKhxfv40fL1OM1USVR8MSE7o
 71SASYvk2FfTGnUcAQUIRGljoC9Z9tBnvmRnTXJoNd78SNwdQNN6x1/o8aD7XV/gL52S
 uoCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098461; x=1797703261;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3X8D/rSAqRr+1bq7NlfQhJuO7uMVD31Id0GMB5+87P4=;
 b=mhC7vRTpiOhiYREhTVc2OSMdvC2QT3/eaer7ipd6X2jfqD44yoBKY6XGM+I2Ji6sq4
 vsaHulfztmvs9RmiMd0tfqfy5HuRplre+DqxTeBQ1kmN3LodTmju9GCG+QP1SQQKmF0G
 ONo6k6UPaZz3BblFvMDiP0OK508H5Y0Z29+3DzBJnGUlyYi03/ELP3V0JqUK9dJCmymU
 dFZRNtPHGlCrmwmKj30OPBgur+UunchvSE/67i7P4mT0q0TJasXcJ0njW4GVED7fJPea
 zylQScOG12MMG7F/Y79HGfnXLivX2Trw5Cbv3EyZHK3lzWX1Gg8BPhccUbHOdNlGUTOy
 HhkA==
X-Gm-Message-State: APuU4Z/XmXKKXPKaF6nA7WPoOF6tChPjtkEplrKgsz3eB1CKUa1jHcLz
 DVa2iJytUFr7l8Glu9DORyXZS/tcpPXUA4A2gt3JlNHN1qWrnGyqq/xbPwMS7BNWuY4=
X-Gm-Gg: AZFdTZdvxRAGfTjh0QhF1XA87mhZQbo8DY0AxehymkeJXtJ9i4SsUigdA4B8Pymc8+3
 lMt3h1wRkZm0j1NJc/IouJexOb2/Kdkci7C3k1jdfyh6R89Md8E4dui2GH4oamGRKXWv//Z/7AR
 GsU7GBJDUdDpbumrVr4cmi6mdaYfcDACzOJrKkdv95lE4DIMAlJcCUVtwXfxqMsT2cU0zNK8h+N
 VXsxpzxWn1d0eQnN8UCOQz5i3tMTMvWV4Rn/7iYAfnl6nVRfWNueNDU5Pq4i+3vVg6h2xxLVXgg
 2hBjhGqp5E35DbA0KrvNkZeGuvGKKjzTHfL9Emd4HNVmz6We+9ARweoosaz90Ozfh1CPwR3xg3D
 SiW0ygH2xziSSTv28xuvDb2FTxOo+9bm9futUVCV25SwIKKN07sKxvie41U14RyaeSTWJ9XFTkn
 fLFHanJv2EfDSjBlfgrC3M+uhqQoNWNQii+oSDx+fbOhcyDdETsWIppJmqonu5O+9cobRtGf3pe
 +g9F3Mc2ys0a8mfg1778MbU9T8yOKV3Pf0SeRBAcOO/FL+SrgN1j0eqNneLJCC72LkN5ZF3HNgH
 vvsNDrJ83r4k0vi1YnkR3CLOI0O5dKkg/6oEedgBPO2YJxZvVz+h/OGtW0KIGObizasKx1PWyYI
 D6O21W6RpIa4OtofjWSM13Wy5We3hYbCTzQ==
X-Received: by 2002:a05:600c:3b04:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bc368957ffmr30772655e9.24.1797098461084; 
 Sat, 12 Dec 2026 10:01:01 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:00 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 12/20] lib/amdgpu/amd_memory: Convert doc comments to
 gtk-doc format
Date: Sat, 12 Dec 2026 17:59:43 +0000
Message-ID: <20261212175952.61212-13-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most doc comments in amd_memory.c are empty Doxygen templates
("@param name" lines without any description), have no symbol line,
or use kernel-doc syntax ("name - short description"). gtk-doc can't
parse them, and building docs reports "Symbol name not found at the
start of the comment block" for them.

Add the symbol line to every block and convert the kernel-doc ones to
the gtk-doc layout. Remove the empty "@param" and "@return" lines, since
they hold no text.

Also turn the "/**" comment above the memory protection table inside
virtual_alloc_memory() into a plain "/*" comment, since it is not a
doc comment.

No functional changes. This removes all "Symbol name not found"
warnings for amd_memory.c from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/amdgpu/amd_memory.c | 75 +++++++++++++----------------------------
 1 file changed, 24 insertions(+), 51 deletions(-)

diff --git a/lib/amdgpu/amd_memory.c b/lib/amdgpu/amd_memory.c
index 12fe23c65..6df7d5dee 100644
--- a/lib/amdgpu/amd_memory.c
+++ b/lib/amdgpu/amd_memory.c
@@ -35,15 +35,7 @@
 #include <inttypes.h>
 
 /**
- *
- * @param device_handle
- * @param size
- * @param alignment
- * @param type
- * @param flags
- * @param vmc_addr
- * @param va_handle
- * @return
+ * gpu_mem_alloc:
  */
  amdgpu_bo_handle
  gpu_mem_alloc(amdgpu_device_handle device_handle,
@@ -79,14 +71,7 @@
 }
 
  /**
-  *
-  * @param dev
-  * @param size
-  * @param alignment
-  * @param heap
-  * @param flags
-  * @param bo
-  * @return
+  * amdgpu_bo_alloc_wrap:
   */
 int
 amdgpu_bo_alloc_wrap(amdgpu_device_handle dev, unsigned size,
@@ -112,11 +97,7 @@ amdgpu_bo_alloc_wrap(amdgpu_device_handle dev, unsigned size,
 }
 
  /**
-  *
-  * @param bo
-  * @param va_handle
-  * @param vmc_addr
-  * @param size
+  * gpu_mem_free:
   */
  void
  gpu_mem_free(amdgpu_bo_handle bo,
@@ -137,17 +118,7 @@ amdgpu_bo_alloc_wrap(amdgpu_device_handle dev, unsigned size,
 }
 
 /**
- *
- * @param dev
- * @param size
- * @param alignment
- * @param heap
- * @param flags
- * @param bo
- * @param cpu
- * @param mc_address
- * @param va_handle
- * @return
+ * amdgpu_bo_alloc_and_map:
  */
 int
 amdgpu_bo_alloc_and_map(amdgpu_device_handle dev, unsigned size,
@@ -278,11 +249,7 @@ amdgpu_bo_alloc_and_map_raw(amdgpu_device_handle dev, unsigned size,
 }
 
 /**
- *
- * @param bo
- * @param va_handle
- * @param mc_addr
- * @param size
+ * amdgpu_bo_unmap_and_free:
  */
 void
 amdgpu_bo_unmap_and_free(amdgpu_bo_handle bo, amdgpu_va_handle va_handle,
@@ -295,12 +262,7 @@ amdgpu_bo_unmap_and_free(amdgpu_bo_handle bo, amdgpu_va_handle va_handle,
 }
 
 /**
- *
- * @param dev
- * @param bo1
- * @param bo2
- * @param list
- * @return
+ * amdgpu_get_bo_list:
  */
 int
 amdgpu_get_bo_list(amdgpu_device_handle dev, amdgpu_bo_handle bo1,
@@ -312,9 +274,9 @@ amdgpu_get_bo_list(amdgpu_device_handle dev, amdgpu_bo_handle bo1,
 }
 
 /**
+ * amdgpu_command_submission_multi_fence_wait_all:
+ *
  * MULTI FENCE
- * @param device
- * @param wait_all
  */
 void amdgpu_command_submission_multi_fence_wait_all(amdgpu_device_handle device,
 						    bool wait_all)
@@ -445,13 +407,15 @@ uint64_t get_available_vram(amdgpu_device_handle dev)
 }
 
 /**
- * get_gpu_memory_info - Get GPU memory information
+ * get_gpu_memory_info:
  * @device: AMDGPU device handle
  * @vram_size: Output for VRAM usable heap size
  * @cpu_accessible_vram_size: Output for CPU accessible VRAM usable heap size
  * @gtt_size: Output for GTT usable heap size
  *
- * Returns 0 on success, error code on failure.
+ * Gets GPU memory information.
+ *
+ * Returns: 0 on success, error code on failure.
  */
 int get_gpu_memory_info(amdgpu_device_handle device,
 			       uint64_t *vram_size,
@@ -484,6 +448,8 @@ int get_gpu_memory_info(amdgpu_device_handle device,
 }
 
 /**
+ * create_dmabuf:
+ *
  * Create a DMA-BUF to encapsulate system memory (using amdgpu_bo_alloc instead of DRM_IOCTL_GEM_CREATE)
  * Workflow: Allocate GPU-accessible BO -> Map to user space -> Copy system memory data -> Export as DMA-BUF
  */
@@ -537,7 +503,7 @@ free_bo:
 }
 
 /**
- * virtual_mem_to_gpu_bo - Map user-space virtual memory to GPU buffer object
+ * virtual_mem_to_gpu_bo:
  * @device: AMDGPU device handle
  * @cpu_ptr: Pointer to user-space memory to map
  * @size: Size of the memory region to map
@@ -547,7 +513,8 @@ free_bo:
  *
  * This function converts a user-space memory region to a DMA-BUF, imports it
  * as a GPU buffer object (BO), and maps it to the GPU's virtual address space.
- * Returns 0 on success, negative error code on failure.
+ *
+ * Returns: 0 on success, negative error code on failure.
  */
 int virtual_mem_to_gpu_bo(amdgpu_device_handle device,
 			  void *cpu_ptr,
@@ -619,12 +586,14 @@ int virtual_mem_to_gpu_bo(amdgpu_device_handle device,
 }
 
 /**
+ * virtual_alloc_memory:
+ *
  * Virtual memory allocation wrapper
  */
 void *virtual_alloc_memory(void *address, unsigned int size, int memProtection)
 {
 	void *ptr;
-	/**
+	/*
 	* Memory protection flags mapping table
 	*
 	* This array maps logical memory protection combinations to the corresponding
@@ -667,6 +636,8 @@ void *virtual_alloc_memory(void *address, unsigned int size, int memProtection)
 }
 
 /**
+ * virtual_free_memory:
+ *
  * Virtual memory free wrapper
  */
 bool virtual_free_memory(void *address, unsigned int size)
@@ -680,6 +651,8 @@ bool virtual_free_memory(void *address, unsigned int size)
 }
 
 /**
+ * wait_on_value:
+ *
  * Wait for specific value in memory with timeout
  */
 bool wait_on_value(unsigned int *ptr, unsigned int expected)
-- 
2.53.0

