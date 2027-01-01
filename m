Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EB2606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=Dt2Kv07S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjdFg-00057t-TG; Fri, 01 Jan 2027 09:05:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdFe-00057l-FC
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:03 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdFb-00089O-BS
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:02 -0500
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 701E4h8Z050936
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 1 Jan 2027 23:04:43 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=Ty/vndia94b4E9PS3r1hu1jG82n/qzWCDK1XFU4Yc+w=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798812283; v=1;
 b=Dt2Kv07Swvb5P3cqOlZrQ0h81yAsN550MvnQTCKdMvulRAuO96N6a0rc9/hMnv64
 ZpL7LDr9cRkxdmuJRgKfkI9WQwMy1JX6SGUkQzJ5Sn9j6n++SlEy5cq0kGWiN7Pu
 yziqV+oC50I5XgOiSw76rSKiol/5qxyz9fKIGPMLZqOijP4BwzCWb4HqWs8Eislk
 nvYDBknvDnJZajCiit3QM5Bw+ET5XhB8wGGi31KJvsOaS1MH/HMZ+HA7A7FxC3QP
 a+ssEE8dMlvc6CIqBLQvILG0uE4nDHvFgMTAhjzqdECzWvi5lga8gck/3n3PBwer
 CW+E5gSd+URpb0wFqBqYJw==
Message-ID: <77af1bf0-38f2-421a-a277-a0d2c975b08b@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 1 Jan 2027 23:04:43 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 12/25] docs/interop/vhost-user-gpu: document socket
 lifetime
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 vhost-user@lists.linux.dev
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
 <20261230-issue-4848-v9-12-9f9056a52521@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261230-issue-4848-v9-12-9f9056a52521@redhat.com>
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

On 2026/12/30 19:08, Marc-André Lureau wrote:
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
>   docs/interop/vhost-user-gpu.rst | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 6e65a1b78741..19836499044a 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -187,6 +187,23 @@ New messages and communication changes are negotiated thanks to the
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
> +enabled. The back-end must negotiate the protocol features again on
> +the new socket.
> +
> +When the device is stopped, the front-end may close its end of the
> +socket or keep it for the next start. If it keeps it, replies to
> +requests sent before the stop may still arrive after it. The back-end
> +must consume and discard them, so they are not taken for the replies to
> +later requests.

The discard rule is too broad. On a retained socket, patch 8 
deliberately keeps an outstanding GET_PROTOCOL_FEATURES callback across 
queue stop. Its reply completes negotiation on that same socket. Please 
limit the requirement to replies for abandoned requests.

Regards,
Akihiko Odaki

> +
>   Message types
>   -------------
>   
> 


