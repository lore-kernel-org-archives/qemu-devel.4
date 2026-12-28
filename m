Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C86606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=q/EQMNqe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7z6-0003kU-LP; Mon, 28 Dec 2026 05:29:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yZ-0003Mg-V4
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:29:16 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yY-0000oX-5k
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:29:11 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSAT8rc007247
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Mon, 28 Dec 2026 19:29:08 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=ZzAZyQCjYf+js2NSKObSP4ZYrerQY3zp+Rn++Ua8t4A=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798453748; v=1;
 b=q/EQMNqe0F7/ApjcItA7QCvGd/zJYvGPNnQdN3GQgHo6/2xSGBMghNKjSj/hpG0c
 NDzmrQCX9wCbvdsWG4ZLmhdsGBeFBVHURX+khP9uQIyL4zZ5cTZGWN80TJ4RsfRU
 imlzXew8NYsnEwg2QJX9ProRVM3dTBhCeO2rk6vrBaUytUPBSayUvqwkcv3rTXJW
 0nOPYP3K0+gLmNGq73+m+ZPtayBx2lDAEKuUSHDfBBLWbUUQMQd1FGinlLh9xPyO
 GFFIcxCLyVy8YmW4z5slfuOAwjtUc49isyAiZ5KFXy2vrcjL3K3HkBgI0Gr85wEW
 TM5PdK5GyjS/cUZpnC5Baw==
Message-ID: <66f1ab45-eec1-4112-b9ba-dcf5afadb81f@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:29:07 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 14/22] hw/display/vhost-user-gpu: keep the display
 socket while running
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-14-a95201970bb0@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261210-issue-4848-v8-14-a95201970bb0@redhat.com>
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
> vhost_user_gpu_set_status() creates a new display socket each time the
> status is written with DRIVER_OK set and the VM running, including when
> the device is already started. qemu_chr_fe_init() then overwrites
> vhost_chr without releasing the previous chardev, which leaks along with
> its socket, and the fd handler stays installed on the previous fd while
> vhost_user_gpu_chr_read() reads from the new chardev.
> 
> Only create the socket when the device has none.
> vhost_user_backend_start() already returns early when started.
> 
> Fixes: 267f664658fe ("hw/display: add vhost-user-vga & gpu-pci")
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

One non-blocking note below:

> ---
>   hw/display/vhost-user-gpu.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/display/vhost-user-gpu.c b/hw/display/vhost-user-gpu.c
> index a079e75ae4fa..e4ea959726f4 100644
> --- a/hw/display/vhost-user-gpu.c
> +++ b/hw/display/vhost-user-gpu.c
> @@ -566,7 +566,7 @@ vhost_user_gpu_set_status(VirtIODevice *vdev, uint8_t val)
>       Error *err = NULL;
>   
>       if (val & VIRTIO_CONFIG_S_DRIVER_OK && vdev->vm_running) {
> -        if (!vhost_user_gpu_do_set_socket(g, &err)) {
> +        if (g->vhost_gpu_fd == -1 && !vhost_user_gpu_do_set_socket(g, &err)) {

On EOF, tcp_chr_sync_read() closes g->vhost_chr, but vhost_gpu_fd is 
left unchanged. A subsequent DRIVER_OK write therefore skips socket 
creation.

More broadly, it might make more sense to use 
qio_channel_socket_new_fd() with coroutines to avoid tracking the socket 
across two separate variables (vhost_chr and vhost_gpu_fd), though that 
is a separate topic.

Regards,
Akihiko Odaki

>               error_report_err(err);
>               return 0;
>           }
> 


