Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5211C606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=IldlJCHL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7yt-0003Ou-QE; Mon, 28 Dec 2026 05:29:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yb-0003Mi-4W
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:29:19 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xi7yZ-0000y4-0e
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:29:12 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6BSAT1fY007224
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Mon, 28 Dec 2026 19:29:01 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=DSKAl7D/0wEh/uUoLgMnzkIkPDOU9XL9zuUWNJAMV40=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798453741; v=1;
 b=IldlJCHLJLVdUXS5aX8dR0VuK2vNfO96vF8FooP4ugTNRoelf67Fg5MvB2UlBp8p
 Mi7SrTA82vhtA7CZKshkFFMh+D8cGeRQBl9E+C5ORVATE8QR5rDDQGHOwzMg9IwR
 ccYIyCct7T3N3pknyDBHf1qrcwE7JW2RbOhLkHj2NzAwqQBTHIatG73X8RPE00tK
 pKfmXqHlNwUryl1/5yPzxmZ8A1yyRP3Ez/i5MhDgWC0KYHQHUZhas4aMVsGcJu0i
 LyQ+paHl82oycMUUVXXt9SmHN/a7hrPiMZ+oXI0wFFR7ErMBIzXO+fIB65mViJDM
 tSNJ8vzgReTup6beakiqFw==
Message-ID: <c10c1f42-0202-4ede-a574-a498a4847231@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 28 Dec 2026 19:29:01 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 11/22] docs/interop/vhost-user-gpu: document socket
 lifetime
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 vhost-user@lists.linux.dev
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
 <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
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
> The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
> more than once, nor what happens to outstanding replies when the device
> stops. QEMU sends a new socket on each device start, and a front-end
> may also keep the socket across a restart, so the back-end has to
> replace the socket and discard stale replies.
> 
> Document both cases.
> 
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   docs/interop/vhost-user-gpu.rst | 18 ++++++++++++++++++
>   1 file changed, 18 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 6e65a1b78741..0c9aafb1b46e 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -187,6 +187,24 @@ New messages and communication changes are negotiated thanks to the
>   Communication
>   =============
>   
> +Socket lifetime
> +---------------
> +
> +The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
> +for example on each device start. The back-end must then stop using the
> +previous socket, including any reply it was waiting for.
> +
> +A new socket resets the protocol state: no protocol feature is
> +enabled, and the scanouts, DMABUFs and cursor set on the previous
> +socket are dropped. The back-end must negotiate the protocol features
> +and set the scanouts again on the new socket before updating them.

This requires dropping scanouts, DMA-BUFs and cursor state on socket 
replacement, then setting scanouts again before updating them.

Neither implementation does this:
- The frontend retains its display state across stop.
- The backend replaces the socket and negotiates features without
   replaying scanouts.

I think it is simpler to limit the scope to the pure protocol and to 
leave the frontend and backend state manipulated with the protocol intact.

Regards,
Akihiko Odaki

> +
> +When the device is stopped, the front-end may close its end of the
> +socket or keep it for the next start. If it keeps it, replies to
> +requests sent before the stop may still arrive after it. The back-end
> +must consume and discard them, so they are not taken for the replies to
> +later requests.
> +
>   Message types
>   -------------
>   
> 


