Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E88A606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=YrYez3cR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7yF-0003Ja-II; Mon, 28 Dec 2026 05:28:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yD-0003J7-72
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:28:49 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yA-0004CO-3Q
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:28:48 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSASZqP006939
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Mon, 28 Dec 2026 19:28:35 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=HKCfJ1N+6K1j6aWCx4Kpq5BsXvcUuJOTLZYsiLwTcnA=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798453715; v=1;
 b=YrYez3cRqZ/g9cs8nP4D22geSC+o5++FMBAe6kkaRs1SGGP1CQEzvGwncsMeD77R
 zeg/6YabU1PoBrPKotqTXOcyf8GoOGQkmKLIof/SoPGrfREbpb2inGlPEQEddtoe
 4VHrk/ISaLyMjNMU2giIqEnJ21ElMo0MsI72zNgUbXuFs6Tug9B3b/5H7bpAjwav
 jgMPjiHRw1TvwP7V7zBz/FD9UfTxtGvl3LEBY3hVRQ6rz8rvFRF3LMMISMSg/6T8
 RK61f47YfPl/a8gvTBDCpYTL7A3xOvtKUxu3vWxMcp9SFgV9eKiCOKwilvnUAR69
 OwSSTxh0F0Q7QpAqt5pX3w==
Message-ID: <40207d9d-1425-408a-b724-8846d0c2ff98@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:28:34 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: Re: [PATCH v8 04/22] contrib/vhost-user-gpu: handle short reads and
 writes on the frontend socket
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-4-a95201970bb0@redhat.com>
Content-Language: en-US
In-Reply-To: <20261210-issue-4848-v8-4-a95201970bb0@redhat.com>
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
> The GPU socket is a stream socket, so read() and sendmsg() may transfer
> less than requested. vg_sock_fd_read() and vg_sock_fd_write() only
> warned about it and returned the partial count, which the callers do
> not check, leaving the stream out of sync.
> 
> A read returning 0 when the frontend closed its end was not reported as
> an error either, so vg_recv_msg() went on to parse uninitialized data.
> 
> Loop until the whole buffer is transferred, and report EOF as an error.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

However, I found a pre-existing issue while reviewing this, so let me 
note it below:

> ---
>   contrib/vhost-user-gpu/vhost-user-gpu.c | 55 ++++++++++++++++++++++++++-------
>   1 file changed, 44 insertions(+), 11 deletions(-)
> 
> diff --git a/contrib/vhost-user-gpu/vhost-user-gpu.c b/contrib/vhost-user-gpu/vhost-user-gpu.c
> index 19d6e4eed48e..bdaa21721b42 100644
> --- a/contrib/vhost-user-gpu/vhost-user-gpu.c
> +++ b/contrib/vhost-user-gpu/vhost-user-gpu.c
> @@ -93,17 +93,28 @@ vg_cmd_to_string(int cmd)
>       }
>   }
>   
> -static int
> +static ssize_t
>   vg_sock_fd_read(int sock, void *buf, ssize_t buflen)
>   {
> -    int ret;
> +    ssize_t ret, total = 0;
>   
> -    do {
> -        ret = read(sock, buf, buflen);
> -    } while (ret < 0 && (errno == EINTR || errno == EAGAIN));
> +    while (total < buflen) {
> +        do {
> +            ret = read(sock, (char *)buf + total, buflen - total);
> +        } while (ret < 0 && (errno == EINTR || errno == EAGAIN));

This is written as if the GPU socket were non-blocking (using a GLib 
source and handling EAGAIN), which makes sense in theory since the 
frontend could otherwise block the backend on the GPU socket while 
waiting for vhost virtqueue commands, causing a deadlock.

In practice, however, vhost-user-gpu never sets the socket non-blocking, 
and QEMU passes a blocking one. Even if it were non-blocking, spinning 
on EAGAIN would waste CPU without resolving the deadlock.

This patch interacts with that flaw: if the frontend passes a 
non-blocking socket with only partial data available, read() returns the 
initial chunk and the loop can end up polling on EAGAIN for the rest. 
That isn't a fault of this patch, though, which is why I kept my
Reviewed-by above.

Regards,
Akihiko Odaki

>   
> -    g_warn_if_fail(ret == buflen);
> -    return ret;
> +        if (ret < 0) {
> +            g_debug("%s: read: %s", G_STRFUNC, g_strerror(errno));
> +            return -1;
> +        }
> +        if (ret == 0) {
> +            g_debug("%s: frontend closed the connection", G_STRFUNC);
> +            return -1;
> +        }
> +        total += ret;
> +    }
> +
> +    return total;
>   }
>   
>   static void
> @@ -139,10 +150,10 @@ vg_wait_ok(VuGpu *g)
>                                  source_wait_cb, g);
>   }
>   
> -static int
> +static ssize_t
>   vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
>   {
> -    ssize_t ret;
> +    ssize_t ret, total;
>       struct iovec iov = {
>           .iov_base = (void *)buf,
>           .iov_len = buflen,
> @@ -173,8 +184,30 @@ vg_sock_fd_write(int sock, const void *buf, ssize_t buflen, int fd)
>           ret = sendmsg(sock, &msg, MSG_NOSIGNAL);
>       } while (ret == -1 && (errno == EINTR || errno == EAGAIN));
>   
> -    g_warn_if_fail(ret == buflen);
> -    return ret;
> +    if (ret < 0) {
> +        g_debug("%s: sendmsg: %s", G_STRFUNC, g_strerror(errno));
> +        return -1;
> +    }
> +
> +    /*
> +     * The fd goes with the first byte, send the rest without ancillary
> +     * data.
> +     */
> +    total = ret;
> +    while (total < buflen) {
> +        do {
> +            ret = send(sock, (char *)buf + total, buflen - total,
> +                       MSG_NOSIGNAL);
> +        } while (ret == -1 && (errno == EINTR || errno == EAGAIN));
> +
> +        if (ret < 0) {
> +            g_debug("%s: send: %s", G_STRFUNC, g_strerror(errno));
> +            return -1;
> +        }
> +        total += ret;
> +    }
> +
> +    return total;
>   }
>   
>   void
> 


