Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C2B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:44:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiMFO-0002ia-8P; Mon, 28 Dec 2026 20:43:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xiMF8-0002hc-2Z
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 20:43:16 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xiMF4-0006VJ-Sr
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 20:43:13 -0500
Received: from loongson.cn (unknown [10.20.42.62])
 by gateway (Coremail) with SMTP id _____8Cx_9IdEDNrUgotAA--.14529S3;
 Tue, 29 Dec 2026 09:42:53 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxMeEaEDNrzgEAAA--.64S2;
 Tue, 29 Dec 2026 09:42:52 +0800 (CST)
Subject: Re: [PATCH] linux-user/loongarch64: Deliver SIGSEGV for failed bounds
 checks
To: Quintin Kong <quintin.kong@foxmail.com>
Cc: qemu-devel@nongnu.org, 17746591750@163.com, laurent@vivier.eu,
 deller@gmx.de
References: <4d70b54d-fb78-cb55-6f23-33c5295d0e54@loongson.cn>
 <tencent_9E9DCB0591CEDD69307BAF563334133B1009@qq.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <483f6a57-46e9-3a8b-a6c0-97623a80966c@loongson.cn>
Date: Tue, 29 Dec 2026 09:43:57 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <tencent_9E9DCB0591CEDD69307BAF563334133B1009@qq.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxMeEaEDNrzgEAAA--.64S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWrKr4fWF13Kw17KFykXr47Awc_yoW8Jr1rpa
 yfArsFgFWxXF90vwnF9w18Xr1Y9r4xKFWUWw1fGw1jyas8Xr1jyrW0qayj9FWDWws3G3y7
 ZF13KayxWFy5ZagCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
 Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
 8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
 xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
 AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
 14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
 kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
 wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
 4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8zwZ7UU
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/28 下午11:39, Quintin Kong wrote:
> On 2026/12/28 10:29, Bibo Mao wrote:
>> I am ok with modification in linux-user/loongarch64/cpu_loop.c, only
>> that with test case fails to run in mainline world on my physical
>> hardware machines.
> 
> Hi Bibo,
> 
> Thank you for running this on real LoongArch machines. I have only run
> my test on QEMU.
> 
> I think the reason may be a missing alignment check in QEMU. The test
> uses address 2 for ldgt.d and ldle.d, which is not aligned. Could you
> please confirm what happens on your physical machine: is the signal
> SIGBUS?
yes, there is SIGBUS error, the detailed siginfo is "signal 7 si_code 1 
addr 2".

Maybe there should be aligned address check with QEMU TCG with ldgt 
class instructions, however that is another topic.
> 
> If so, I will use an aligned address in the test case and send a v2.
> It may also mean that there is a separate alignment check issue in QEMU.
> 
> Should I base v2 on your series "target/loongarch: Small enhancement
> about exception"? With it, CSR_BADV is no longer set in user mode, so I
> would use env->exception.badv in cpu_loop.c instead.
It will be better if it is based on this patch.

Regards
Bibo Mao
> 
> Regards,
> Quintin
> 


