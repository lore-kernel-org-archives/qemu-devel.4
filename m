Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11493606A683
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=G45rsrcc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjdGw-00064k-5p; Fri, 01 Jan 2027 09:06:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdGQ-0005fA-BD
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:54 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdGO-0008RY-4N
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:50 -0500
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 701E5j4F051290
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 1 Jan 2027 23:05:46 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=j51JJIp4xEHi1gzu3vvlP0wojkIzmpaBTjkvk2cjo2M=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798812346; v=1;
 b=G45rsrccuzFGEr89D5LCPXGTp/x118OAHGCPKPZqBbqTEHsTi9xfZaglrMKClAHw
 MIyzn3FsyPEDpFieDy3/iT3mGoaTdaq+Ar94nlL3xhk5e+dH/u410mLzX1aWfUM2
 tQyLFPOz0/Am5pCXLbm7DmYgMpA+bikw0wS8R3nppXWF4oncD8CF2BwL6V4X/DmL
 caHW5CstlbqeNkXrF0N3yQFK+2LwuXeVYqkTV2EDV5z+MV2Tjw0J4doHlQbn7HQx
 IfGJmlA3ivoSFXRQXNnOKCpzQRtmu1ROEUK8iQUVk/BvXCQyD8m+1HJtJrKBudvN
 xIkdQw/OMdl7fVpQry5e8A==
Message-ID: <80064e7c-a9e3-4196-97c0-b1d10e5b13c7@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 1 Jan 2027 23:05:45 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 19/25] contrib/vhost-user-gpu: validate the scanout
 bounds
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
 <20261230-issue-4848-v9-19-9f9056a52521@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261230-issue-4848-v9-19-9f9056a52521@redhat.com>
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

On 2026/12/30 19:09, Marc-André Lureau wrote:
> The frontend validates the dmabuf scanout bounds and stride, but it can
> only log an invalid message. Validate the scanout in the backend too, so
> the guest command fails with VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER
> instead of silently losing the scanout.
> 
> Use the same helper as the frontend, so both apply the 16x16 minimum and
> the 16384 maximum, including to the backing buffer. The software
> renderer gets the check as well.

This says the 16384 limit also covers the backing buffer, which is no 
longer true since v8.

Regards,
Akihiko Odaki

> 
> The dmabuf stays opaque: don't check the format, and don't derive the
> stride from it.
> 
> Suggested-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 10 ++++------
>   contrib/vhost-user-gpu/virgl.c          | 21 ++++++++++++++++++++-
>   2 files changed, 24 insertions(+), 7 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index 770ff3bfcfbe..c525d27af733 100644
> --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> @@ -22,6 +22,7 @@
>   #include "vugpu.h"
>   #include "hw/virtio/virtio-gpu-bswap.h"
>   #include "hw/virtio/virtio-gpu-pixman.h"
> +#include "hw/virtio/virtio-gpu-scanout.h"
>   #include "virgl.h"
>   #include "vugbm.h"
>   
> @@ -840,12 +841,9 @@ vg_set_scanout(VuGpu *g,
>           return;
>       }
>   
> -    if (ss.r.x > res->width ||
> -        ss.r.y > res->height ||
> -        ss.r.width > res->width ||
> -        ss.r.height > res->height ||
> -        ss.r.x + ss.r.width > res->width ||
> -        ss.r.y + ss.r.height > res->height) {
> +    if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
> +                                         ss.r.width, ss.r.height,
> +                                         res->width, res->height)) {
>           g_critical("%s: illegal scanout %d bounds for"
>                      " resource %d, (%d,%d)+%d,%d vs %d %d",
>                      __func__, ss.scanout_id, ss.resource_id, ss.r.x, ss.r.y,
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index a9a07773a30c..b08f715bf1cb 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -15,6 +15,7 @@
>   #include "qemu/osdep.h"
>   #include <virglrenderer.h>
>   #include "virgl.h"
> +#include "hw/virtio/virtio-gpu-scanout.h"
>   
>   #include <epoxy/gl.h>
>   
> @@ -396,7 +397,7 @@ virgl_cmd_set_scanout(VuGpu *g,
>   
>       memset(&info, 0, sizeof(info));
>   
> -    if (ss.resource_id && ss.r.width && ss.r.height) {
> +    if (ss.resource_id) {
>           uint64_t modifiers = 0;
>           ret = virgl_get_resource_info_modifiers(ss.resource_id, &info,
>                                                   &modifiers);
> @@ -407,6 +408,24 @@ virgl_cmd_set_scanout(VuGpu *g,
>               return;
>           }
>   
> +        if (!virtio_gpu_scanout_bounds_valid(ss.r.x, ss.r.y,
> +                                             ss.r.width, ss.r.height,
> +                                             info.width, info.height)) {
> +            g_critical("%s: illegal scanout %d bounds for resource %d,"
> +                       " rect (%d,%d)+%d,%d vs %d %d\n",
> +                       __func__, ss.scanout_id, ss.resource_id,
> +                       ss.r.x, ss.r.y, ss.r.width, ss.r.height,
> +                       info.width, info.height);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
> +        if (info.stride <= 0) {
> +            g_critical("%s: illegal stride %d for resource %d\n",
> +                       __func__, info.stride, ss.resource_id);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_INVALID_PARAMETER;
> +            return;
> +        }
> +
>           int fd = -1;
>           if (virgl_renderer_get_fd_for_texture(info.tex_id, &fd) < 0) {
>               g_critical("%s: failed to get fd for texture\n", __func__);
> 


