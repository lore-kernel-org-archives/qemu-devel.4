Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBB0606A68E
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:56:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiMRN-00052M-5Q; Mon, 28 Dec 2026 20:55:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xiMRG-00051b-8S
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 20:55:47 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xiMRC-0002Wa-Oi
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 20:55:45 -0500
Received: from loongson.cn (unknown [10.20.42.62])
 by gateway (Coremail) with SMTP id _____8AxntAXEzNr5QotAA--.14494S3;
 Tue, 29 Dec 2026 09:55:35 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxr+AUEzNrMAIAAA--.22S2;
 Tue, 29 Dec 2026 09:55:32 +0800 (CST)
Subject: Re: loongarch64: KVM support in TCG
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, 17746591750@163.com,
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Tianrui Zhao <zhaotianrui@loongson.cn>, Huacai Chen <chenhuacai@kernel.org>
References: <20261227081507-mutt-send-email-mst@kernel.org>
 <254187ee-a4d1-483f-82d4-275ebbbcbc57@loongson.cn>
 <20261228050026-mutt-send-email-mst@kernel.org>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <2664fa69-4b92-68c3-d7b8-daa168f541b5@loongson.cn>
Date: Tue, 29 Dec 2026 09:56:39 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261228050026-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxr+AUEzNrMAIAAA--.22S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Ww4fAFW8AF4ftrW3uw1UCFX_yoW8Xw43pF
 W8GF12kFW8JF1Syws2g3ZIyFWFk3s3CrWjgrn8GryUXas0qF1Iq3W09Fy5ua47CFs2gayj
 yFyYq34IgFyUAFXCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
 Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
 8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AK
 xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
 AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
 14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
 kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAF
 wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
 4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU82g43UU
 UUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1.867,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/28 下午6:02, Michael S. Tsirkin wrote:
> On Mon, Dec 28, 2026 at 09:17:03AM +0800, Bibo Mao wrote:
>>
>>
>> 在 2026/12/27 21:25, Michael S. Tsirkin 写道:
>>> Season's greetings!
>>>
>>> So, I wanted to test kvm loongarch64 support, and had no hardware. What
>>> to do but vibe code LVZ support in QEMU TCG, then boot linux with kvm
>>> within that?  I did just that, and L2 QEMU it boots L2 linux to shell
>>> within kvm and seems stable so far, I am using it for my testing.
>>> KVM unit tests pass, too.
>>>
>>> If someone else has the same need, the patch is here:
>>>
>>> https://git.kernel.org/pub/scm/virt/kvm/mst/qemu.git/log/?h=kvm-tcg/loongarch64
>>>
>>> Question to maintainers: is there interest in upstreaming it?  According
>>> to the new QEMU policy, I'm supposed to get maintainer commitment before
>>> working on it since it's LLM generated.  Naturally, I'll review myself
>>> before posting.
>> yes, we are doing LVZ support in TCG mode. Since it is a big patch, we are
>> going to merge it by steps, such as merge modified framework APIs and some
>> common header files with LVZ support at first, and then LVZ c code in next
>> step.
>>
>> Regards
>> Bibo Mao
> 
> Sounds like you have it well in hand, good. Maybe my branch will be
> helpful for you as a reference then. Thanks.
Absolutely, your branch is a good reference. Maybe I should speed up the 
code review and merge flow for the LVZ feature.

Regards
Bibo Mao
> 
> 
>>>
>>> If no one wants to look at 1.5K lines of LLM generated code, I
>>> understand, and that's ok too.
>>>
>>> Thanks!
>>>


