Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE27606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=X+iWnRCy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi3xf-00052b-Cx; Mon, 28 Dec 2026 01:11:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xi3xc-00052A-BE
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 01:11:56 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xi3xa-0005y0-D6
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 01:11:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798438309; bh=dc4MsmdaY0Ka3ZWLTrX67qXoK8vMY8hmP40gRhWFXkc=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=X+iWnRCyzfnKJLMLJ+w+Cn176hM3F/5FPp6OtAPEFb6K8kR9ok8ABMoT2AE1nEkS7
 9R6adi5ox79JtWmOn+j42OWObJUfK9voQ7oB0MWx6KDby4xKhc+TmMkwFW0k4FzRkM
 FALAVYKtYPm/gEjCvdSt6A28IKVObJnF64KnmuHQ=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 28 Dec 2026 07:11:49 +0100 (CET)
X-EA-Auth: O0mTte3H+PZfqkTVVj2AkEJJ/jTAbq/ckbIKqd8UncWIltg2ZdPQg7COldVGGiV8wKJwRvtT40tIhVDZxc0C7OduTR+rlwn6
Message-ID: <c7aca34e-eaa5-4083-9221-d1e0b222c77b@mailo.com>
Date: Mon, 28 Dec 2026 07:11:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] target/xtensa: Describe RER and WER register operands
Content-Language: en-US
To: Max Filippov <jcmvbkbc@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Fabiano Rosas <farosas@suse.de>
References: <20261119230205.4744-1-philmd@oss.qualcomm.com>
 <20261119230205.4744-2-philmd@oss.qualcomm.com>
 <CAMo8BfLfgqcvJuqNH=X0-eS8EKq_4E=E+7kpN1v-unPvmjh0eA@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <CAMo8BfLfgqcvJuqNH=X0-eS8EKq_4E=E+7kpN1v-unPvmjh0eA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/12/26 11:52, Max Filippov wrote:
> On Thu, Nov 19, 2026 at 3:02 PM Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> Supply the two register operands missing from the dc233c, lx106
>> and dsp3400 ISA tables. RER writes its destination and reads its
>> address; WER reads both.
>>
>> The translator expects these operands and otherwise consumes
>> uninitialized arguments when a guest accesses an external register.
> 
> There are two issues here: one is that the translator doesn't check how
> many arguments the core configuration actually provides for each opcode,
> the other is that the specific opcode in the specific cores that are a part of
> QEMU actually violate the translator's expectations.
> 
> I believe that it's the first issue that is more severe, because it affects the
> cores that may be imported by the QEMU users.
> 
> Also fixing the second issue by changing the core configuration doesn't
> make sense to me: missing arguments in the opcode definitions likely
> mean that the opcodes weren't implemented completely, so when
> there's a mismatch the translator should issue a diagnostic message
> and an invalid opcode exception.
> 
> Let me prepare that fix.

Thank you Max :)



