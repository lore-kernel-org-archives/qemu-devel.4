Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9600606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=s2o0rZuq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU1e-00018j-Ba; Sat, 26 Dec 2026 10:49:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTz4-0005gQ-F7; Sat, 26 Dec 2026 10:47:04 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTz2-0002BZ-NF; Sat, 26 Dec 2026 10:47:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798159842; bh=sBrrqwH2s0doj+1mJIbXlPrGUy6yMf7eQlW1uw4CTNk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=s2o0rZuqv67jVYl6bW/hRX7AmTqru7WqztIg4aIW3QBNrLLJMokkFO4r6uwjGZxgQ
 VkYoCw2g602XyDHMhvgQ+yPM8gj/WVnTMMm00fk/fl0QXuI59nmL/H3h2HCK38ilnA
 +8Lk3BIAVWou66aIZ1BUxdkEqL+f5PKy0Gu2TmiC0tAxaHE8UxPxAD9GizrPEmFdnn
 KhiSRU/qEGvwnUhPA/uUKiLpLlL/0i2kWmQ1Q6C/niZMpNGgz/jBjFykrRQYeghiXI
 t+1bubejdTU8AazX3+OmSm+5ybstZjHtqWGcpWylWkSlLTgJ8NyxcI0gaPmsRVVkpj
 roeHMoorHXlSQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 93FB51F3688;
 Fri, 25 Dec 2026 03:50:42 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 883C647F86B;
 Fri, 25 Dec 2026 03:50:42 +0300 (MSK)
Message-ID: <a3a5f23b-47ae-4bc2-8613-700e5e3df114@tls.msk.ru>
Date: Fri, 25 Dec 2026 03:50:42 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/91] riscv-to-apply queue
To: Alistair <alistair@alistair23.me>, alistair23@gmail.com,
 qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
 <b4848d71-6d42-4a98-a6ec-f8503899ff85@tls.msk.ru>
 <bdbfc92536cb302de6387342e002e3db6339fe2b.camel@alistair23.me>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <bdbfc92536cb302de6387342e002e3db6339fe2b.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 05:05, Alistair wrote:
> On Tue, 2026-12-22 at 15:37 +0300, Michael Tokarev wrote:

>>   From this large patch set, with a lot of fixes all over, only
>>
>>    88/91 target/riscv: Generate access fault if sc comparison fails
>>
>> is Cc'ed to qemu-stable.  Are the other fixes not worh picking up,
>> or not needed, for the stable qemu series (10.0.x, 11.1.x, 11.2.x)?
> 
> Anything with a `Fixes` tag should also be back ported to any series
> that has the original commit.
Hi!

This patchset is really troublesome for the stable series.  It has
its own inter-dependencies, for example,

  987ff19440 hw/riscv/server_platform_ref: fix UART baud rate

depends on

  5d30da5ebf hw/riscv: make UART FDT helper consider baud rate

so the two should go together (nothing wrong with that, but it
all adds up).  And it has a lot of dependencies in older series,
especially in 10.0.x, and especially in tests, due to Make=>meson
tests conversion happened between 11.1 and 11.2.  Every test
case, which is very good to have, I have to manually add to
the appropriate Makefile, and for some - eg test-mstatush-mpelp -
I have yet to figure out how to run them (the file is in
riscv32/ while it is being run form riscv64/meson.build -
again, not a big deal but it all drains a lot of time).

I spent 2 days trying to back-port stuff from there, ended up
at 987ff19440, and will hold with this patchset for now, -
it requires too much resources on my side.  So I'm not
applying anything, - also because I can't even test things,
as `meson test' does not even work when qemu is built with
--target-list=riscv64-softmmu - because a lot of tests
assume x86, apparently, and rebuilding everything on each
step to ensure I did the right thing is, again, too time-
consuming.

At the very least, maybe we can draw some line - which changes
are needed for 10.0.x too and which can be avoided there.  I
dunno, - 10.0 is used in debian stable currently, which is our
test target, and having good support in there is welcomed.

Or maybe we can pick stuff for 11.2.x only and omit 11.1.x
and 10.0.x entirely (especially with the situation with tests).

Or skip tests in <11.2, which is sad thing to do but heck,
maybe it's better to have a fix w/o test instead of no fix.

BTW, the test thing: once at least one meson.build is touched,
./configure has to be re-run, so a tiny change requires another
slow ./configure run.  It's annoying :)

Thanks,

/mjt

