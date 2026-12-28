Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4E0606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=YlNClzKL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7yH-0003K7-6B; Mon, 28 Dec 2026 05:28:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yF-0003Jk-LO
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:28:51 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yD-0005s9-Du
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:28:51 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSASk30007100
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Mon, 28 Dec 2026 19:28:46 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=7flbjSgKVLkouZV+uaz8XXP8ronD6JRT3NESDkxkNNs=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798453727; v=1;
 b=YlNClzKL6kSUaeLo+l6+EdfL1RBY9B7SQVOjMbq0yZr2/R290lO/K+Te8HNrCTwd
 CINy9z7wOgwrE6QEBfGhobe7SXB1aYh9ZZv/k36/P1X+BJV17LOUeWlp3qR4Is04
 sYkuUXd+PplMVQN7D9sa2yA3rRbwdHWXzfkynzFOmawmOussA/7euVCRtKqGUpnm
 rFbx/AaCiwQ0bPUJMDB1Z+cG7lIYWal6q0pXWKJ69Xipz/PdZDRd90CPj+n1u9fp
 wp9rii3mZiq7E+lnsz8besR0WTtypp6cKDNpOG0ZCrlFZlC54M8THu2WfiSo7Q1z
 yBint8Z5WpJ91ZUKE6ZwxQ==
Message-ID: <1b9f6b9f-7ea0-40eb-ad35-a648d56f6a28@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:28:46 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 05/22] contrib/vhost-user-gpu: report frontend send
 failures to the guest
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-5-a95201970bb0@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261210-issue-4848-v8-5-a95201970bb0@redhat.com>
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
> vg_send_msg() closes the GPU socket when a write fails, but returns
> nothing, so commands that depend on the frontend complete with
> VIRTIO_GPU_RESP_OK_NODATA even though nothing reached it.
> 
> Worse, GET_DISPLAY_INFO, GET_EDID, RESOURCE_FLUSH and the protocol
> feature negotiation then register a reply source on the closed socket.
> The reply never comes, so wait_in stays set and the control queue is
> blocked for good.
> 
> Return whether the message was sent, complete the command with
> VIRTIO_GPU_RESP_ERR_UNSPEC when it was not, and do not wait for a reply
> in that case. Resource unref and scanout disable are done on the backend
> side regardless, so they still complete successfully.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

But I also found on a pre-existing issue for this patch too:

> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 69 ++++++++++++++++++++++++---------
>   contrib/vhost-user-gpu/virgl.c          | 14 +++++--
>   contrib/vhost-user-gpu/vugpu.h          |  4 +-
>   3 files changed, 64 insertions(+), 23 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index bdaa21721b42..fa451c9d532a 100644
> --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> @@ -142,12 +142,18 @@ source_wait_cb(gint fd, GIOCondition condition, gpointer user_data)
>       return G_SOURCE_REMOVE;
>   }
>   
> -void
> +bool
>   vg_wait_ok(VuGpu *g)
>   {
>       assert(g->wait_in == 0);
> +
> +    if (g->sock_fd < 0) {
> +        return false;
> +    }
> +
>       g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
>                                  source_wait_cb, g);
> +    return true;
>   }
>   
>   static ssize_t
> @@ -210,13 +216,16 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
>       return total;
>   }
>   
> -void
> +bool
>   vg_send_msg(VuGpu *vg, const VhostUserGpuMsg *msg, int fd)
>   {
>       if (vg_sock_fd_write(vg->sock_fd, msg,
>                            VHOST_USER_GPU_HDR_SIZE + msg->size, fd) < 0) {
>           vg_sock_fd_close(vg);
> +        return false;
>       }
> +
> +    return true;
>   }
>   
>   bool
> @@ -330,7 +339,10 @@ vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
>   
>       assert(vg->wait_in == 0);
>   
> -    vg_send_msg(vg, &msg, -1);
> +    if (!vg_send_msg(vg, &msg, -1)) {
> +        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        return;
> +    }
>       vg->pending_cmd = cmd;
>       vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
>                                  get_display_info_cb, vg);
> @@ -379,7 +391,10 @@ vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd)
>   
>       assert(vg->wait_in == 0);
>   
> -    vg_send_msg(vg, &msg, -1);
> +    if (!vg_send_msg(vg, &msg, -1)) {
> +        cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +        return;
> +    }
>       vg->pending_cmd = cmd;
>       vg->wait_in = g_unix_fd_add(vg->sock_fd, G_IO_IN | G_IO_HUP,
>                                  get_edid_cb, vg);
> @@ -736,12 +751,6 @@ vg_set_scanout(VuGpu *g,
>   
>       scanout = &g->scanout[ss.scanout_id];
>   
> -    scanout->resource_id = ss.resource_id;
> -    scanout->x = ss.r.x;
> -    scanout->y = ss.r.y;
> -    scanout->width = ss.r.width;
> -    scanout->height = ss.r.height;
> -
>       struct vugbm_buffer *buffer = &res->buffer;
>   
>       if (vugbm_buffer_can_get_dmabuf_fd(buffer)) {
> @@ -762,7 +771,11 @@ vg_set_scanout(VuGpu *g,
>           };
>   
>           if (vugbm_buffer_get_dmabuf_fd(buffer, &fd)) {
> -            vg_send_msg(g, &msg, fd);
> +            if (!vg_send_msg(g, &msg, fd)) {
> +                close(fd);
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +                return;
> +            }
>               close(fd);
>           }

The added error path corectly propagates the error, but the error of 
vugbm_buffer_get_dmabuf_fd() is not propagated.

Regards,
Akihiko Odaki

>       } else {
> @@ -771,12 +784,21 @@ vg_set_scanout(VuGpu *g,
>               .size = sizeof(VhostUserGpuScanout),
>               .payload.scanout = (VhostUserGpuScanout) {
>                   .scanout_id = ss.scanout_id,
> -                .width = scanout->width,
> -                .height = scanout->height
> +                .width = ss.r.width,
> +                .height = ss.r.height
>               }
>           };
> -        vg_send_msg(g, &msg, -1);
> +        if (!vg_send_msg(g, &msg, -1)) {
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            return;
> +        }
>       }
> +
> +    scanout->resource_id = ss.resource_id;
> +    scanout->x = ss.r.x;
> +    scanout->y = ss.r.y;
> +    scanout->width = ss.r.width;
> +    scanout->height = ss.r.height;
>   }
>   
>   static void
> @@ -847,8 +869,12 @@ vg_resource_flush(VuGpu *g,
>                       .height = height,
>                   }
>               };
> -            vg_send_msg(g, &vmsg, -1);
> -            vg_wait_ok(g);
> +            if (!vg_send_msg(g, &vmsg, -1) || !vg_wait_ok(g)) {
> +                pixman_region_fini(&region);
> +                pixman_region_fini(&finalregion);
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +                break;
> +            }
>           } else {
>               size_t bpp =
>                   PIXMAN_FORMAT_BPP(pixman_image_get_format(res->image)) / 8;
> @@ -885,11 +911,16 @@ vg_resource_flush(VuGpu *g,
>                                      0, 0, 0, 0,
>                                      width, height);
>               pixman_image_unref(img);
> -            vg_send_msg(g, msg, -1);
> +            if (!vg_send_msg(g, msg, -1)) {
> +                cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            }
>               g_free(msg);
>           }
>           pixman_region_fini(&region);
>           pixman_region_fini(&finalregion);
> +        if (cmd->error) {
> +            break;
> +        }
>       }
>       pixman_region_fini(&flush_region);
>   }
> @@ -1159,7 +1190,9 @@ set_gpu_protocol_features(VuGpu *g)
>           .request = VHOST_USER_GPU_GET_PROTOCOL_FEATURES,
>       };
>   
> -    vg_send_msg(g, &msg, -1);
> +    if (!vg_send_msg(g, &msg, -1)) {
> +        return;
> +    }
>       assert(g->wait_in == 0);
>       g->wait_in = g_unix_fd_add(g->sock_fd, G_IO_IN | G_IO_HUP,
>                                  protocol_features_cb, g);
> diff --git a/contrib/vhost-user-gpu/virgl.c b/contrib/vhost-user-gpu/virgl.c
> index 3242bf13586d..919a43cb72f7 100644
> --- a/contrib/vhost-user-gpu/virgl.c
> +++ b/contrib/vhost-user-gpu/virgl.c
> @@ -120,6 +120,7 @@ virgl_cmd_resource_unref(VuGpu *g,
>                   .size = sizeof(VhostUserGpuDMABUFScanout),
>                   .payload.dmabuf_scanout.scanout_id = i,
>               };
> +            /* ignore potential error */
>               vg_send_msg(g, &msg, -1);
>               g->scanout[i].resource_id = 0;
>           }
> @@ -439,7 +440,11 @@ virgl_cmd_set_scanout(VuGpu *g,
>               msg.size = sizeof(VhostUserGpuDMABUFScanout);
>           }
>   
> -        vg_send_msg(g, &msg, fd);
> +        if (!vg_send_msg(g, &msg, fd)) {
> +            close(fd);
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            return;
> +        }
>           close(fd);
>       } else {
>           VhostUserGpuMsg msg = {
> @@ -448,6 +453,7 @@ virgl_cmd_set_scanout(VuGpu *g,
>               .payload.dmabuf_scanout.scanout_id = ss.scanout_id,
>           };
>           g_debug("disable scanout");
> +        /* ignore potential error */
>           vg_send_msg(g, &msg, -1);
>       }
>       g->scanout[ss.scanout_id].resource_id = ss.resource_id;
> @@ -480,8 +486,10 @@ virgl_cmd_resource_flush(VuGpu *g,
>               .payload.update.width = rf.r.width,
>               .payload.update.height = rf.r.height
>           };
> -        vg_send_msg(g, &msg, -1);
> -        vg_wait_ok(g);
> +        if (!vg_send_msg(g, &msg, -1) || !vg_wait_ok(g)) {
> +            cmd->error = VIRTIO_GPU_RESP_ERR_UNSPEC;
> +            return;
> +        }
>       }
>   }
>   
> diff --git a/contrib/vhost-user-gpu/vugpu.h b/contrib/vhost-user-gpu/vugpu.h
> index 1c2b0ed4fbe8..bfca1e0484ca 100644
> --- a/contrib/vhost-user-gpu/vugpu.h
> +++ b/contrib/vhost-user-gpu/vugpu.h
> @@ -205,9 +205,9 @@ void    vg_cleanup_mapping_iov(VuGpu *g, struct iovec *iov, uint32_t count);
>   void    vg_get_display_info(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
>   void    vg_get_edid(VuGpu *vg, struct virtio_gpu_ctrl_command *cmd);
>   
> -void    vg_wait_ok(VuGpu *g);
> +bool    vg_wait_ok(VuGpu *g);
>   
> -void    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
> +bool    vg_send_msg(VuGpu *g, const VhostUserGpuMsg *msg, int fd);
>   
>   bool    vg_recv_msg(VuGpu *g, uint32_t expect_req, uint32_t expect_size,
>                       gpointer payload);
> 


