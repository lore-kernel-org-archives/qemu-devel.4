Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDF2606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ZCKfiSAP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgOho-0006V5-Dr; Wed, 23 Dec 2026 10:56:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgOhm-0006Ug-HT
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:56:42 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xgOhk-0003kw-8w
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 10:56:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798041390; bh=MtQDBPPZGvuu5E2MKnPlMLTU37uK2YhQfqaL2rpZm14=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=ZCKfiSAPnmW+grOa+9hFCjs45Z7cpbf73oLTdU/YLkD/tVXftzqzie4rS/Zorh58b
 Bocr72gfQgvCYKKj4nXuRgkokTUkOznjjLcsnnbchqAGVVo3Ck0hebRJ7uuLvptqlR
 qGCusALahzFejicZiKO14g4S64vA/QvUs4T2zBa0=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 23 Dec 2026 16:56:30 +0100 (CET)
X-EA-Auth: ijENpZET/uOkiWWl+17Vbk54rX6bAmOaLgofaolLTKAPWUG5ElgbHH51qYTOjGov8lscNl+P56mTwC6zhym+KNHpsk7WUCqK
Message-ID: <d815d78c-e4f0-4519-8adc-fd7d304a55fc@mailo.com>
Date: Wed, 23 Dec 2026 16:56:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
Content-Language: en-US
To: "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Cc: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Ayrton Munoz <a.munoz3327@gmail.com>, qemu-devel@nongnu.org,
 kraxel@redhat.com
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
 <20261222144416-mutt-send-email-mst@kernel.org>
 <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
 <CAAjaMXYwcuVBkDUu1aOjQZXZ4DjdOOH1J09402BeSXYPv7Y5sw@mail.gmail.com>
 <85266876-8052-4e32-a09c-57744d1df39c@mailo.com>
 <20261223065609-mutt-send-email-mst@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261223065609-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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

On 23/12/26 12:56, Michael S. Tsirkin wrote:
> On Wed, Dec 23, 2026 at 12:03:48PM +0100, Philippe Mathieu-Daudé wrote:
>> On 23/12/26 11:42, Manos Pitsidianakis wrote:
>>> On Wed, Dec 23, 2026 at 5:57 AM Ayrton Munoz <a.munoz3327@gmail.com> wrote:
>>>>
>>>> On Tue, Dec 22, 2026 at 2:45 PM Michael S. Tsirkin <mst@redhat.com> wrote:
>>>>>
>>>>> On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
>>>>>> Check if period_bytes is zero before checking if it divides buffer_bytes.
>>>>>> This avoids undefined behavior when computing buffer_bytes % period_bytes.
>>>>>> Without this a virtio-snd driver in the guest kernel can crash QEMU with
>>>>>> SIGFPE on x86 hosts.
>>>>>>
>>>>>> Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
>>>>>> Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
>>>>>> ---
>>>>>>    hw/audio/virtio-snd.c | 2 +-
>>>>>>    1 file changed, 1 insertion(+), 1 deletion(-)
>>>>>>
>>>>>> diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
>>>>>> index 750f9b961e..69f2f19fe4 100644
>>>>>> --- a/hw/audio/virtio-snd.c
>>>>>> +++ b/hw/audio/virtio-snd.c
>>>>>> @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
>>>>>>            return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
>>>>>>        }
>>>>>>
>>>>>> -    if (le32_to_cpu(params->buffer_bytes)
>>>>>> +    if (params->period_bytes == 0 || le32_to_cpu(params->buffer_bytes)
>>>>>
>>>>> break line after || pls
>>>>>
>>>>>>            % le32_to_cpu(params->period_bytes) != 0) {
>>>>>>            error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
>>>>>>                         "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
>>>>
>>>> Actually I just saw this was already fixed, and just hasn't landed in
>>>> master. Sorry about that, I'll double-check qemu-devel logs next time.
>>>>
>>>> https://lore.kernel.org/qemu-devel/20261202-fix-4998-v1-1-c903b2e6a465@linaro.org/
>>>
>>> Yes indeed.
>>>
>>> Michael, could you pick up that patch? I could send a PR myself, but
>>> it's not urgent and it's only one patch anyway.
>>
>> Since it missed the release, it now needs:
>>
>> Cc: qemu-stable@nongnu.org
>>
>> I can amend and queue if MST is OK.
>>
>>
> 
> Replied on that one. And no, it does not need to be in stable. It's not
> a bugfix.

OK sorry for the noise.



