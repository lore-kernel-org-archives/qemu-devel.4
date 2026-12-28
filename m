Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95114606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=ne1Lxah0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi833-0005n2-Ga; Mon, 28 Dec 2026 05:33:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi82z-0005me-FY
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:33:45 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi82x-0007qy-AL
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:33:45 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSAXe0J008585
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Mon, 28 Dec 2026 19:33:41 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=Yv021ONGbFLwvbXPDTUwyYMvhVS5NNcERR+uBkVTkJo=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798454021; v=1;
 b=ne1Lxah07GCohol5NNyHKN/uVGVQrLyxSaymjUm8vGuuVw2//6Rai1D1L0SnFpei
 Bd1CqaRYaB7ufDwRwH30OyX3x93zGRNwu7b54kx4rybXdXIb1ikd8mJhJP/LSFYM
 Y/FsBRr1bwHJjnN4274uTdrf/uyQOFbuM35JiX0lV3a8M2zDpsGMprvUp0BGeo0t
 40b8o5J7mk2rcj8r1POCflgnWaKLLY/nPN+ZaSS+QB8bgseeVKBTHUjhgA5s7DgD
 1hsWgex1itIZ0EsfKADUWoaJXtd8Fxuj3coCCFi7vZG+/uP15qtFymk1SZ85rZxb
 TF0fkcoDObKBQbnvTbuT9A==
Message-ID: <a699ab86-9346-40d6-8fdb-d4f906eb1c27@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:33:40 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 22/22] contrib/vhost-user-gpu: use the stride of the
 exported dmabuf
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-22-a95201970bb0@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261210-issue-4848-v8-22-a95201970bb0@redhat.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/10 21:59, Marc-André Lureau wrote:
> virgl_renderer_get_fd_for_texture2() returns the stride and offset that
> eglExportDMABUFImageMESA() gave the exported dmabuf. Use that stride.
> Reject a scanout with a non-zero offset, as the scanout message has no
> field to carry it.
> 
> This fixes dmabuf import/shared with Intel driver when the resolution
> stride is not 256-byte aligned.
> 
> Reject multi-planar textures for now. Left for later (after 11.2
> release): add new message / field for offset and multi-planes.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

Side note on a pre-existing issue in the fallback path below:

> ---
>   contrib/vhost-user-gpu/virgl.c | 78 +++++++++++++++++++++++++++++++++++-------
>   1 file changed, 66 insertions(+), 12 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index b08f715bf1cb..52cd3f287799 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -19,6 +19,23 @@
>   
>   #include <epoxy/gl.h>
>   
> +/*
> + * VIRGL_CHECK_VERSION available since libvirglrenderer 1.0.1 and was fixed
> + * in 1.1.0. Undefine bugged version of the macro and provide our own.
> + */
> +#if defined(VIRGL_CHECK_VERSION) && \
> +    VIRGL_VERSION_MAJOR == 1 && VIRGL_VERSION_MINOR < 1
> +#undef VIRGL_CHECK_VERSION
> +#endif
> +
> +#ifndef VIRGL_CHECK_VERSION
> +#define VIRGL_CHECK_VERSION(major, minor, micro) \
> +    (VIRGL_VERSION_MAJOR > (major) || \
> +     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR > (minor)) || \
> +     (VIRGL_VERSION_MAJOR == (major) && VIRGL_VERSION_MINOR == (minor) && \
> +      VIRGL_VERSION_MICRO >= (micro)))
> +#endif
> +
>   void
>   vg_virgl_update_cursor_data(VuGpu *g, uint32_t resource_id,
>                               gpointer data)
> @@ -350,18 +367,25 @@ virgl_resource_detach_backing(VuGpu *g,
>   static int
>   virgl_get_resource_info_modifiers(uint32_t resource_id,
>                                     struct virgl_renderer_resource_info *info,
> -                                  uint64_t *modifiers)
> +                                  uint64_t *modifiers,
> +                                  int *planes)
>   {
>       int ret;
>   #ifdef VIRGL_RENDERER_RESOURCE_INFO_EXT_VERSION
> -    struct virgl_renderer_resource_info_ext info_ext;
> +    struct virgl_renderer_resource_info_ext info_ext = { 0 };
>       ret = virgl_renderer_resource_get_info_ext(resource_id, &info_ext);
>       if (ret) {
>           return ret;
>       }
>   
>       *info = info_ext.base;
> -    *modifiers = info_ext.modifiers;
> +    if (info_ext.has_dmabuf_export) {
> +        *modifiers = info_ext.modifiers;
> +        *planes = info_ext.planes;
> +    } else {
> +        *modifiers = 0;
> +        *planes = 1;
> +    }
>   #else
>       ret = virgl_renderer_resource_get_info(resource_id, info);
>       if (ret) {
> @@ -373,6 +397,7 @@ virgl_get_resource_info_modifiers(uint32_t resource_id,
>        * getting the modifiers was not possible.
>        */
>       *modifiers = 0;
> +    *planes = 1;
>   #endif
>   
>       return 0;
> @@ -399,8 +424,9 @@ virgl_cmd_set_scanout(VuGpu *g,
>   
>       if (ss.resource_id) {
>           uint64_t modifiers = 0;
> +        int planes = 1;
>           ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
> -                                                &modifiers);
> +                                                &modifiers, &planes);
>           if (ret) {
>               g_critical("%s: illegal resource specified %d\n",
>                          __func__, ss.resource_id);
> @@ -408,6 +434,12 @@ virgl_cmd_set_scanout(VuGpu *g,
>               return;
>           }
>   
> +        if (planes > 1) {
> +            g_critical("%s: multi-planar resource %d is not supported\n",
> +                       __func__, ss.resource_id);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
>           if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
>                                                ss.r.width, ss.r.height,
>                                                info.width, info.height)) {
> @@ -419,20 +451,42 @@ virgl_cmd_set_scanout(VuGpu *g,
>               cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
>               return;
>           }
> -        if (info.stride <= 0) {
> +
> +        int fd = -1;
> +        int stride = info.stride;
> +        int offset = 0;
> +        bool exported = false;
> +
> +#if VIRGL_CHECK_VERSION(0, 7, 0)
> +        exported = virgl_renderer_get_fd_for_texture2(info.tex_id, &fd,
> +                                                      &stride, &offset) == 0;
> +#endif
> +        if (!exported) {
> +            stride = info.stride;
> +            offset = 0;
> +            if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {

virgl_renderer_get_fd_for_texture() returns positive EINVAL on EGL 
export failure.

Regards,
Akihiko Odaki

> +                g_critical("%s: failed to get fd for texture\n", __func__);
> +                cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
> +                return;
> +            }
> +        }
> +        assert(fd >= 0);
> +
> +        if (stride <= 0) {
>               g_critical("%s: illegal stride %d for resource %d\n",
> -                       __func__, info.stride, ss.resource_id);
> +                       __func__, stride, ss.resource_id);
> +            close(fd);
>               cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
>               return;
>           }
>   
> -        int fd = -1;
> -        if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
> -            g_critical("%s: failed to get fd for texture\n", __func__);
> -            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID;
> +        if (offset) {
> +            /* the scanout message has no field to carry the buffer offset */
> +            g_critical("%s: unsupported dmabuf offset %d\n", __func__, offset);
> +            close(fd);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
>               return;
>           }
> -        assert(fd >= 0);
>           VhostUserGpuMsg msg = {
>               .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
>               .payload.dmabuf_scanout.x =  ss.r.x,
> @@ -441,7 +495,7 @@ virgl_cmd_set_scanout(VuGpu *g,
>               .payload.dmabuf_scanout.height = ss.r.height,
>               .payload.dmabuf_scanout.fd_width = info.width,
>               .payload.dmabuf_scanout.fd_height = info.height,
> -            .payload.dmabuf_scanout.fd_stride = info.stride,
> +            .payload.dmabuf_scanout.fd_stride = stride,
>               .payload.dmabuf_scanout.fd_flags = info.flags,
>               .payload.dmabuf_scanout.fd_drm_fourcc = info.drm_fourcc
>           };
> 


