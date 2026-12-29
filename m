Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F98606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=NIy4m+dI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xif0n-00011v-0e; Tue, 29 Dec 2026 16:45:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xif0l-00011U-1w
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:45:39 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xif0j-0001KP-7K
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:45:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798580735; bh=0dEUqT+t7QqYxxHQpvaijpSuMtHq9kxxdErldXvqbQU=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:References:From:
 In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=NIy4m+dIulvZ5VxkWX9fRFi9L4cylQodXSuuDI64T0oy3p2wZpBn0lbrdfd50CqUl
 ldgNnFfdBvI5xU8IEqVpcjE0D1IKZLi/rxvfwRnj7Idoj6Kr32L5crnIj96TqtGzjN
 u8lZ87s/kecnk2fy05NdF1mviphrZZOo7s2xIqNo=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:45:35 +0100 (CET)
X-EA-Auth: 7RLZQLfHBJMkBFAthYC2zIM+2SAH3o6tzz+C/oidF2aflLBgtsSY85xAJqBbd/LDUga8aOzSbgC0oyFE5AgGQmnEHFgBLGwz
Message-ID: <9072de5f-decd-4b18-af75-c2dd52eb8b20@mailo.com>
Date: Tue, 29 Dec 2026 22:45:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] accel/tcg: Use AES rounds in tb_hash_func() when
 the host has them
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261223102740.80448-1-philmd@mailo.com>
 <a759cf38-0079-4c65-adb3-084ab928465c@linaro.org>
 <775a4286-4547-4b4c-a7f0-521ec95801e8@mailo.com>
 <1bb96c45-8ad2-40b6-b9ed-dc78d443328b@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <1bb96c45-8ad2-40b6-b9ed-dc78d443328b@linaro.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 20:54, Richard Henderson wrote:
> On 12/29/26 22:49, Philippe Mathieu-Daudé wrote:
>> On 29/12/26 12:37, Richard Henderson wrote:
>>> On 12/23/26 21:27, Philippe Mathieu-Daudé wrote:
>>>> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>>>
>>>> Since v1:
>>>> - HOST_BIG_ENDIAN (rth)
>>>>
>>>> Implement Richard suggestion from [1].
>>>>
>>>> A lane layout like Go aeshash.c [2] was tried and gave no
>>>> latency gain and lower throughput.
>>>>
>>>> AI used for testing / benchmarking.
>>>>
>>>> [1] https://lore.kernel.org/qemu-devel/80de6667- 
>>>> a072-4b98-9654-546c4d6b494f@linaro.org/
>>>> [2] https://raw.githubusercontent.com/golang/ 
>>>> gofrontend/0fe7a277c5d22265a73a4d216bd5d81799634453/libgo/runtime/ 
>>>> aeshash.c
>>>>
>>>> Philippe Mathieu-Daudé (7):
>>>>    accel/tcg: Update stale TranslationBlock::jmp_lock comment
>>>>    accel/tcg: Widen TranslationBlock::flags to 64 bits
>>>>    accel/tcg: Rename tb_hash_func() cf_mask parameter to cflags
>>>>    accel/tcg: Move the xxhash TB hash to tb-hash-func.h
>>>>    tests/bench: Add tb-hash-bench
>>>>    accel/tcg: Hash upper TB flags separately in tb_hash_func()
>>>>    accel/tcg: Use AES rounds in tb_hash_func() when the host has them
>>>>
>>>>   MAINTAINERS                      |   1 +
>>>>   accel/tcg/tb-hash-func.h         |  53 +++++++++
>>>>   accel/tcg/tb-hash.h              |   9 +-
>>>>   include/accel/tcg/tb-cpu-state.h |   2 +-
>>>>   include/exec/translation-block.h |   8 +-
>>>>   accel/tcg/cpu-exec.c             |   2 +-
>>>>   tests/bench/tb-hash-bench.c      | 182 +++++++++++++++++++++++++++ 
>>>> ++++
>>>>   tests/bench/meson.build          |   5 +
>>>>   8 files changed, 255 insertions(+), 7 deletions(-)
>>>>   create mode 100644 accel/tcg/tb-hash-func.h
>>>>   create mode 100644 tests/bench/tb-hash-bench.c
>>>>
>>>
>>> Queued, thanks!
>>
>> I added QEMU_FLATTEN in tb-hash-bench patch and was about to respin v3,
>> do you want it or are we good? Thanks!
> I did it.  And merged now too!

Thank you very much :)




