Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFD4606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=fpGqQDI1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTlm-000812-1M; Sat, 26 Dec 2026 10:33:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xhTlc-0007xs-FE
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 10:33:08 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xhTlX-00016n-MH
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 10:33:08 -0500
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BQFWaH5079618
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Sun, 27 Dec 2026 00:32:36 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=grSM4sEv15FI4p/Rw5M5m0Nat3cY758RDbtUfncCJQM=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798299156; v=1;
 b=fpGqQDI1Ect4EoFpQjmgUE8qV1hgQgKWS9GbiCHoRqEtncBPcuIlLnSrSpcS4Iij
 y+nss89UK4A9qRJcOZBmfctPjLHmxqe0ykOEgzMWE1RUfancvxD57QzGFb5ijfBZ
 dfsk208uuI2508MqcA467vjNrAw6s0bEafkTH9VRQ0rEerguXYsyXNWAmCSVcZOs
 aHDYFYExHKLifh6ecJNX0hjTMEg+0CUiFq1eKjoa1TCz8c262DaxV+sx4pEOgxpm
 I0jpZvNq2Rw0mCQr/06l0cdZzCkFWMzTmD7DDLWgHNgpciVoGIoViG8lDcotDvU4
 0N6TaWPa8RiP1v5EFbaySg==
Message-ID: <6ed3a8a5-ef0a-445f-ab8e-04a2ddf8c9dd@rsg.ci.i.u-tokyo.ac.jp>
Date: Sun, 27 Dec 2026 00:32:36 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v9 0/5] virtio-gpu: Add userptr support and ROCm
 capability
To: "Huang, Honglei" <honghuan@amd.com>, alex.bennee@linaro.org,
 dmitry.osipenko@collabora.com
Cc: mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 qemu-devel@nongnu.org, Ray.Huang@amd.com
References: <20261209021901.2040375-1-honghuan@amd.com>
 <1313c8b7-d033-48d8-9a95-2d47c2e17a01@amd.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <1313c8b7-d033-48d8-9a95-2d47c2e17a01@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=49.212.243.89;
 envelope-from=odaki@rsg.ci.i.u-tokyo.ac.jp; helo=www3579.sakura.ne.jp
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/16 14:23, Huang, Honglei wrote:
> 
> Hi all,
> 
> A soft remind, please let me know if you have any comments, I can
> fix it then return to you after Christmas.

Hi,

Sorry for the late reply. I have one comment regarding error handling.

CTX_ATTACH_RESOURCE can fail because virglrenderer's import guard 
rejects guest-backed IOVs without a revocation contract.

https://gitlab.freedesktop.org/virgl/virglrenderer/-/blob/3103c75cd1233587228c3c7a7c7d21e218c4582c/src/rocm/hsakmt_device.c#L275

However, even in this case, QEMU returns OK_NODATA instead of reporting 
an error to the guest.

Regards,
Akihiko Odaki

> 
> Regards,
> Honglei
> 
> On 12/9/2026 10:18 AM, Honglei Huang wrote:
>> This patch series introduces enhancements to virtio-gpu to improve
>> memory management and GPU virtualization capabilities for ROCm (Radeon 
>> Open Compute)
>> workloads.
>>
>> Usage example:
>>    -device virtio-gpu-gl,hostmem=32G,blob=on,rocm=on
>>
>> The series includes:
>>
>> 1. Add ROCm capset ID 10, VIRTIO_GPU_F_BLOB_READONLY and
>>    VIRTIO_GPU_BLOB_FLAG_USE_READONLY to the imported Linux headers.
>> 2. Enable ROCm native contexts through the "rocm=on" device property.
>> 3. Replace the qemu side 16384 entry limit with an overflow check.
>> 4. Advertise readonly blob support on virtio-gpu-gl when virglrenderer
>>    supports it.
>> 5. Document ROCm native context in virtio-gpu.rst.
>>
>> See overall detail in virglrenderer pr [1].
>> kernel header change patch: [2].
>> Virtio spec change request: [3].
>>
>> Changes in v9:
>> - Patch 1: merge the two linux-headers updates of v8 (Alex).
>> - Patch 3: use g_size_checked_mul() and PRIu32 (Alex).
>> - Patch 4: each context type handles the readonly flag in virglrenderer;
>>    offer VIRTIO_GPU_F_BLOB_READONLY only on virtio-gpu-gl with a
>>    virglrenderer that supports the flag(Akihiko).
>> - Patch 5: document ROCm native context in virtio-gpu.rst (Alex).
>>
>> Changes in v8:
>> - Rebase onto current master.
>> - Patches 1, 4: generate with update-linux-headers.sh from [2] (Alex).
>> - Patch 2: add Dmitry's Reviewed-by.
>> - Patch 3: check entry array size overflow, not a fixed limit (Dmitry).
>> - Patch 5: advertise readonly blobs generically (Dmitry).
>>
>> Changes in v7:
>> - Replace the obsolete USE_USERPTR=0x8 / USERPTR_RDONLY=0x10 header
>>    definitions with negotiated BLOB_READONLY feature bit 6 and
>>    USE_READONLY=0x8.
>> - Use ROCm capset ID 10 rather than 8.
>> - Add readonly advertisement for the paired ROCm blob backend.
>>
>> Changes in v6:
>> - Changed to RFC status
>> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature flag from patch 1
>> - Added VIRTIO_GPU_BLOB_FLAG_USERPTR_RDONLY flag to patch 1
>>
>> Changes in v5:
>> - Split userptr header updates into dedicated patch (patch 1/4)
>> - Extracted nr_entries limit removal into standalone commit (patch 2/4)
>> - Split ROCm header updates into dedicated patch (patch 3/4)
>> - Removed VIRTIO_GPU_F_RESOURCE_USERPTR feature detection
>> - Keep ROCm capability support with "rocm=on" device property (patch 4/4)
>> - Change corresponding commit messages, change corresponding cover 
>> letter content
>> - Remove RFC label
>>
>> Changes in v4:
>> - Change this series to RFC
>> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>>    alignment with the ROCm ecosystem terminology
>> - Changed device property from "hsakmt=on" to "rocm=on"
>> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>>    VIRTIO_GPU_FLAG_ROCM_ENABLED
>> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>>    VIRGL_RENDERER_USE_ROCM
>> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>>    VIRTIO_GPU_CAPSET_HSAKMT (8)
>> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>>    another thread
>>
>> Changes in v3:
>> - Renamed HSAKMT-related functionality to ROCm for better clarity and
>>    alignment with the ROCm ecosystem terminology
>> - Changed device property from "hsakmt=on" to "rocm=on"
>> - Changed flag from VIRTIO_GPU_FLAG_HSAKMT_ENABLED to
>>    VIRTIO_GPU_FLAG_ROCM_ENABLED
>> - Changed renderer flag from VIRGL_RENDER_USE_HSAKMT to
>>    VIRGL_RENDERER_USE_ROCM
>> - Updated capset handling to use VIRTIO_GPU_CAPSET_ROCM (8) instead of
>>    VIRTIO_GPU_CAPSET_HSAKMT (8)
>> - Removed the error handling fix from patch 1 (virtio-gpu-virgl.c) into
>>    another thread
>>
>> Changes in v2:
>> - Fixed error handling bug in virtio-gpu-virgl.c where the return
>>    value check was inverted (changed from "if (!ret)" to "if (ret != 0)")
>> - Added VIRGL_RENDER_USE_HSAKMT flag initialization in 
>> virtio_gpu_virgl_init()
>>    when HSAKMT support is enabled
>> - Simplified blob resource creation logic by removing complex conditional
>>    branching for userptr vs regular blob handling
>> - Updated commit messages to reflect bug fixes and improvements
>> - Added references to related patches in Linux kernel, virglrenderer, and
>>    ROCm Runtime components for complete feature implementation tracking
>>
>> [1]: https://gitlab.freedesktop.org/virgl/virglrenderer/-/ 
>> merge_requests/1708
>> [2]: https://lore.kernel.org/all/20261202101658.1209083-1- 
>> honghuan@amd.com/
>> [3]: https://lore.kernel.org/virtio-comment/20261209020535.1963721-1- 
>> honghuan@amd.com/
>>
>> Honglei Huang (5):
>>    linux-headers: Update to v7.4-rc2-userptr-v11 (!UPSTREAM)
>>    virtio-gpu: Add ROCm capability support
>>    virtio-gpu: remove the artificial IOV mapping limit
>>    virtio-gpu: advertise readonly blobs
>>    docs/system: document ROCm native context for virtio-gpu
>>
>>   docs/system/devices/virtio/virtio-gpu.rst   | 18 ++++++++++++++++
>>   hw/display/virtio-gpu-base.c                |  3 +++
>>   hw/display/virtio-gpu-gl.c                  |  6 ++++++
>>   hw/display/virtio-gpu-rutabaga.c            |  7 ++++++
>>   hw/display/virtio-gpu-virgl.c               | 24 +++++++++++++++++++++
>>   hw/display/virtio-gpu.c                     | 18 ++++++++++------
>>   include/hw/virtio/virtio-gpu.h              |  6 ++++++
>>   include/standard-headers/linux/virtio_gpu.h |  6 ++++++
>>   8 files changed, 82 insertions(+), 6 deletions(-)
>>
>>
>> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
> 


