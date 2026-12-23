Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7C2606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ZW0rdqbV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgK8i-0007dj-2w; Wed, 23 Dec 2026 06:04:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgK8g-0007dZ-Aq
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:04:10 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgK8e-0002be-Bk
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:04:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798023829; bh=kImHsLowgDDjkdWihOrLqvQQWm6QjOlS9MM1eMJsZyM=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=ZW0rdqbVsQ+86qBcgfo5ffpG2g/whzf72SQK6YP5Q9S5tWt0S1ULvEXQXCbcyLk28
 Kvz8+zuWucJKi54rd30kZsa+KBUfkgGtyDVqmjyD4/MesWRaHUeyQbskpHVzZoqhxy
 ZFcvjfW2k37QwtaoZ+W0uGHLk+XdxlMXrIFNmudw=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 12:03:49 +0100 (CET)
X-EA-Auth: vEuB9WZNsyEbxhq/fqs7mpX+7sSbxlQCWZG5Jz88vbQAHBj2usQ6UBeWXKAuAqxuqmCupWQPR9+etGTo8H6ShBTlzQiI9Htg
Message-ID: <85266876-8052-4e32-a09c-57744d1df39c@mailo.com>
Date: Wed, 23 Dec 2026 12:03:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
Content-Language: en-US
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>
Cc: Ayrton Munoz <a.munoz3327@gmail.com>, qemu-devel@nongnu.org,
 kraxel@redhat.com
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
 <20261222144416-mutt-send-email-mst@kernel.org>
 <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
 <CAAjaMXYwcuVBkDUu1aOjQZXZ4DjdOOH1J09402BeSXYPv7Y5sw@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <CAAjaMXYwcuVBkDUu1aOjQZXZ4DjdOOH1J09402BeSXYPv7Y5sw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

On 23/12/26 11:42, Manos Pitsidianakis wrote:
> On Wed, Dec 23, 2026 at 5:57 AM Ayrton Munoz <a.munoz3327@gmail.com> wrote:
>>
>> On Tue, Dec 22, 2026 at 2:45 PM Michael S. Tsirkin <mst@redhat.com> wrote:
>>>
>>> On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
>>>> Check if period_bytes is zero before checking if it divides buffer_bytes.
>>>> This avoids undefined behavior when computing buffer_bytes % period_bytes.
>>>> Without this a virtio-snd driver in the guest kernel can crash QEMU with
>>>> SIGFPE on x86 hosts.
>>>>
>>>> Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
>>>> Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
>>>> ---
>>>>   hw/audio/virtio-snd.c | 2 +-
>>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>>>
>>>> diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
>>>> index 750f9b961e..69f2f19fe4 100644
>>>> --- a/hw/audio/virtio-snd.c
>>>> +++ b/hw/audio/virtio-snd.c
>>>> @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
>>>>           return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
>>>>       }
>>>>
>>>> -    if (le32_to_cpu(params->buffer_bytes)
>>>> +    if (params->period_bytes == 0 || le32_to_cpu(params->buffer_bytes)
>>>
>>> break line after || pls
>>>
>>>>           % le32_to_cpu(params->period_bytes) != 0) {
>>>>           error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
>>>>                        "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
>>
>> Actually I just saw this was already fixed, and just hasn't landed in
>> master. Sorry about that, I'll double-check qemu-devel logs next time.
>>
>> https://lore.kernel.org/qemu-devel/20261202-fix-4998-v1-1-c903b2e6a465@linaro.org/
> 
> Yes indeed.
> 
> Michael, could you pick up that patch? I could send a PR myself, but
> it's not urgent and it's only one patch anyway.

Since it missed the release, it now needs:

Cc: qemu-stable@nongnu.org

I can amend and queue if MST is OK.




