Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1192E606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 14:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=decyuH53
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjdG9-0005Dk-Ed; Fri, 01 Jan 2027 09:05:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdG2-00059a-RR
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:27 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xjdG1-0008Lt-1N
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 09:05:26 -0500
Received: from [192.168.10.153] (p865013-ipoe.ipoe.ocn.ne.jp [153.242.222.12])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 701E5HQA051050
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Fri, 1 Jan 2027 23:05:17 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=w8FdLup3MuXKUroZ5v82nlQ+z1s5U/ZPP37x4B1q66I=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1798812317; v=1;
 b=decyuH5377L+XgTq2W7bVYVHRXS3tyy4bXT6AUEtPDpNnpuiewWx7i0qXp2ApH2W
 UFDjNL8r4k6uRQd3cF7LipS2zB8hXWetoT698hk0N0/gYILIdxSK/hT0FVw2UuwC
 0wD5z01A53cATD+/SepIgvVlKAr2gUgIcc1FHdn2m7QaONyX0qfass5nTYk5x+Md
 W5jsw1/2X5c4I+UHbvozJlJ6/Aa+m5QJfqHKMI1bxR5bp40oDVjAkKlaJn7dC7/n
 F9K7tWzKqCZMgXWKpJf0HvBvPO9k9kFfFThCJB1kzCMahUhLNA9JFwBLbzVWWvbb
 y2feYn2JrW0Kn6oa6uBSDg==
Message-ID: <f151e8fc-ffe6-4d36-8d30-16f8c9e2ef14@rsg.ci.i.u-tokyo.ac.jp>
Date: Fri, 1 Jan 2027 23:05:17 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 13/25] docs/interop/vhost-user-gpu: document replies
To: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-devel@nongnu.org
Cc: Dmitry R <rdmitry@taktcycles.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 vhost-user@lists.linux.dev
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
 <20261230-issue-4848-v9-13-9f9056a52521@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <20261230-issue-4848-v9-13-9f9056a52521@redhat.com>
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
> The protocol does not say that a request with a reply payload must
> always get a reply. QEMU did not reply to GET_EDID with an invalid
> scanout id, and the back-end, waiting for it, stalled its control
> queue.
> 
> Require a reply to every such request, in request order, and report
> errors in the reply payload, using the virtio-gpu response header type
> where there is one.
> 
> Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> ---
>   docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
> index 19836499044a..db9d75149b7d 100644
> --- a/docs/interop/vhost-user-gpu.rst
> +++ b/docs/interop/vhost-user-gpu.rst
> @@ -204,6 +204,19 @@ requests sent before the stop may still arrive after it. The back-end
>   must consume and discard them, so they are not taken for the replies to
>   later requests.
>   
> +Replies
> +-------
> +
> +The front-end must reply to every request that has a reply payload,
> +even when the request is invalid, since the back-end may wait for it.
> +The reply has the same request type, the reply flag set, and the reply
> +payload documented for the request. Replies are sent in the order of
> +the requests.
> +
> +Errors are reported in the reply payload when it allows it. For a
> +virtio-gpu response structure, the ``type`` field of its header is set
> +to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
> +

This new reply contract exposes an existing frontend limitation. 
vhost_user_gpu_send_msg() ignores the result of a nonblocking write. 
Under backpressure, a pipelining peer can receive a truncated reply or 
no reply, even for a valid request. This also gives patch 4 a concrete 
case where the tail never arrives.

That is a front-end implementation bug, not a flaw in the specification.

Regards,
Akihiko Odaki

>   Message types
>   -------------
>   
> 


