Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DDD606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 08:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=kUQg6zwd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjueT-0004OQ-FC; Sat, 02 Jan 2027 03:39:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjue6-0004J1-NZ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 03:39:32 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjue3-0006Wu-B0
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 03:39:25 -0500
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 7028dFYP094471
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Sat, 2 Jan 2027 17:39:15 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=UXszRGPxvh5qnasgNBdyD3tGPAw5QDTDpHWTZlPd7Xw=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798879155; v=1;
 b=kUQg6zwdLjkjhC3p3nEcojav358/BvlCn56Xu9Ns5rjMd+EAPSMGFSIRIjsFDWtY
 C1oPkpNVR1Jg6ZmxwmgD0PSCIcosSAAblISUyE8eCRGMvNMxpMnjg9u61MKAqMgw
 uP8M39L40irXWrVRxiFZodecxV7yv262k8dVnhFSNfK4kDkl9O9mXSGlXqrwO1wB
 jj8Nmyjoxbb3HgRMKfmXST+n6x1ioUhaN4OrRzyubFhDMUiFIcB7Yt63avMfxzcR
 /o8tPbIMXsi49uTFRRrx6e9ofCYbGq/t8L4N8s/r5QVH2/x4LI2WGraWcEx2qa05
 U+MjYRkVT1kgcbqBf8mi/Q==
Message-ID: <1a0c90b6-0c7f-49da-a728-0bf88bebc4c3@rsg.ci.i.u-tokyo.ac.jp>
Date: Sat, 2 Jan 2027 17:39:15 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 23/26] hw/display/vhost-user-gpu: resize the console
 on dmabuf scanout
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
 <20270102-issue-4848-v10-23-17d52b982b55@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20270102-issue-4848-v10-23-17d52b982b55@redhat.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2027/01/02 16:05, Marc-André Lureau wrote:
> The frontend installs the backend dmabuf with
> qemu_console_gl_scanout_dmabuf() and never resizes the console, unlike
> the in-process virgl/udmabuf paths. The console surface, and with it the
> UI window and, through the UI, the EDID preferred mode reported to the
> guest, stay at the initial size, so the guest display is scaled.
> 
> Resize the console to the scanout first, and release the previous dmabuf
> only after the new one is installed, as virtio_gpu_update_dmabuf() does.
> The scanout size was already checked, which bounds the surface the resize
> allocates.
> 
> Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   hw/display/vhost-user-gpu.c | 20 ++++++++++++--------
>   1 file changed, 12 insertions(+), 8 deletions(-)
> 
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index 93107c94d30a..27f6f1e0a772 100644
> --- a/hw/display/vhost-user-gpu.c
> +++ b/hw/display/vhost-user-gpu.c
> @@ -320,7 +320,7 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>           uint32_t offset = 0;
>           uint32_t stride = m->fd_stride;
>           uint64_t modifier = DRM_FORMAT_MOD_INVALID;
> -        QemuDmaBuf *dmabuf;
> +        QemuDmaBuf *old, *dmabuf;
>   
>           if (m->scanout_id >= g->parent_obj.conf.max_outputs) {
>               error_report("invalid scanout: %d", m->scanout_id);
> @@ -347,17 +347,15 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>           g->parent_obj.enable = 1;
>           s = &g->parent_obj.scanout[m->scanout_id];
>           con = s->con;
> -        dmabuf = g->dmabuf[m->scanout_id];
> -
> -        if (dmabuf) {
> -            qemu_console_gl_release_dmabuf(con, dmabuf);
> -            g_clear_pointer(&dmabuf, qemu_dmabuf_free);
> -        }
> +        old = g->dmabuf[m->scanout_id];
>   
>           if (fd == -1) {
> +            if (old) {
> +                qemu_console_gl_release_dmabuf(con, old);
> +                g_clear_pointer(&g->dmabuf[m->scanout_id], qemu_dmabuf_free);
> +            }
>               vhost_user_gpu_clear_scanout_ds(s);
>               qemu_console_gl_scanout_disable(con);
> -            g->dmabuf[m->scanout_id] = NULL;
>               break;
>           }
>   
> @@ -375,8 +373,14 @@ vhost_user_gpu_handle_display(VhostUserGPU *g, VhostUserGpuMsg *msg)
>                                    &fd, 1, false, m->fd_flags &
>                                    VIRTIO_GPU_RESOURCE_FLAG_Y_0_TOP);
>   
> +        qemu_console_resize(con, m->width, m->height);
>           qemu_console_gl_scanout_dmabuf(con, dmabuf);
>           g->dmabuf[m->scanout_id] = dmabuf;
> +
> +        if (old) {
> +            qemu_console_gl_release_dmabuf(con, old);
> +            qemu_dmabuf_free(old);
> +        }

This new ordering regresses egl-headless:

1. qemu_console_gl_scanout_dmabuf() sets the new scanout.
2. egl_scanout_dmabuf() fails to import the DMA-BUF and keeps the old
    scanout.
3. qemu_console_gl_release_dmabuf() skips
    qemu_console_gl_scanout_disable() because the new scanout is already
    set.
4. egl-headless keeps using the old scanout.

Calling qemu_console_gl_release_dmabuf() before 
qemu_console_gl_scanout_dmabuf() is safer.

Regards,
Akihiko Odaki

>           break;
>       }
>       case VHOST_USER_GPU_DMABUF_UPDATE: {
> 


