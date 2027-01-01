Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961BA606A688
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=ioc9UhYH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjdGg-0005rS-7N; Fri, 01 Jan 2027 09:06:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdGI-0005Sa-P0
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:47 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdGG-0008Nt-In
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:42 -0500
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 701E5bsZ051282
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 1 Jan 2027 23:05:37 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=StvFx1qgwHPFKgCm6UUZbngJbnwq6QNw1WzsO5RuQyk=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798812337; v=1;
 b=ioc9UhYHNTehdm+C5e0aaQkzO+/jm6O/Rl1zq4gafs0tV9GCt+Pk3wKFawTtczp6
 2N2/1RdWwovZmR4LECubFO0kgg9SK/zaM8mw2vUvHs42rSwEM1cJwTST0iNTJHBD
 mCUujwOV0cKcqBf8l7Zcq/sZgQHUups8+8JvLdYBD9OnIM5zbXSlmBDWkgCesaU2
 gI6eNsssMwe0m5AT20h5nSxzq4f11K7spht6xY2Z95F6dSMRM3jD9q5AIke0o7Aj
 XOZ+K9ejZO19MlYViovyrSQcrohVfS1EiLhNo1/qchVA2ODEhHdO7WOKQqSf4Sh1
 zCMvHzdO1a2ijWhgzb5RvA==
Message-ID: <7f65e0d6-2201-4b5e-b86b-805c98b113f6@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 1 Jan 2027 23:05:37 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 17/25] hw/display/vhost-user-gpu: handle display socket
 EOF
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
 <20261230-issue-4848-v9-17-9f9056a52521@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261230-issue-4848-v9-17-9f9056a52521@redhat.com>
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
> The socket chardev closes its fd on EOF, but vhost_gpu_fd is left
> pointing to it. The next DRIVER_OK then sees a display socket and skips
> creating a replacement.
> 
> Watch the chardev close event to drop the fd handler and reset
> vhost_gpu_fd, and release the closed chardev before setting up a new
> socket.
> 
> Reported-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   hw/display/vhost-user-gpu.c | 21 ++++++++++++++++++++-
>   1 file changed, 20 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index 80a5ec61a630..b0936a54f05e 100644
> --- a/hw/display/vhost-user-gpu.c
> +++ b/hw/display/vhost-user-gpu.c
> @@ -483,6 +483,19 @@ vhost_user_gpu_update_blocked(VhostUserGPU *g, bool blocked)
>                           blocked ? NULL : vhost_user_gpu_chr_read, NULL, g);
>   }
>   
> +static void
> +vhost_user_gpu_chr_event(void *opaque, QEMUChrEvent event)
> +{
> +    VhostUserGPU *g = opaque;
> +
> +    if (event != CHR_EVENT_CLOSED) {
> +        return;
> +    }
> +
> +    vhost_user_gpu_update_blocked(g, true);
> +    g->vhost_gpu_fd = -1;

EOF can send an old DMABUF_UPDATE acknowledgement on the replacement 
socket. CHR_EVENT_CLOSED clears vhost_gpu_fd but leaves backend_blocked 
set. If another DRIVER_OK installs a socket before the old GL flush 
completes, vhost_user_gpu_gl_flushed() writes the acknowledgement to the 
new peer. It can arrive ahead of the expected GET_PROTOCOL_FEATURES 
reply and cause the backend to close the replacement. Please clear 
backend_blocked on EOF, as patch 15 already does on stop.

Regards,
Akihiko Odaki

> +}
> +
>   static void
>   vhost_user_gpu_gl_flushed(VirtIOGPUBase *b)
>   {
> @@ -502,6 +515,9 @@ vhost_user_gpu_do_set_socket(VhostUserGPU *g, Error **errp)
>       Chardev *chr;
>       int sv[2];
>   
> +    /* the frontend may have closed the previous socket */
> +    qemu_chr_fe_deinit(&g->vhost_chr, true);
> +
>       if (qemu_socketpair(PF_UNIX, SOCK_STREAM, 0, sv) == -1) {
>           error_setg_errno(errp, errno, "socketpair() failed");
>           return false;
> @@ -515,6 +531,8 @@ vhost_user_gpu_do_set_socket(VhostUserGPU *g, Error **errp)
>       if (!qemu_chr_fe_init(&g->vhost_chr, chr, errp)) {
>           goto err;
>       }
> +    qemu_chr_fe_set_handlers(&g->vhost_chr, NULL, NULL,
> +                             vhost_user_gpu_chr_event, NULL, g, NULL, true);
>       if (vhost_user_gpu_set_socket(&g->vhost->dev, sv[1]) < 0) {
>           error_setg(errp, "Failed to set vhost-user-gpu socket");
>           qemu_chr_fe_deinit(&g->vhost_chr, false);
> @@ -600,7 +618,8 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
>           int ret;
>   
>           /* unblock any wait and stop processing */
> -        if (g->vhost_gpu_fd != -1) {
> +        if (g->vhost_gpu_fd != -1 ||
> +            qemu_chr_fe_backend_connected(&g->vhost_chr)) {
>               vhost_user_gpu_update_blocked(g, true);
>               qemu_chr_fe_deinit(&g->vhost_chr, true);
>               g->vhost_gpu_fd = -1;
> 


