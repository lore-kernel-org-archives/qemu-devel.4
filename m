Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3FE606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=whvlD4ns
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj0cL-0001Sz-9G; Wed, 30 Dec 2026 15:49:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xj0cJ-0001Se-Mh
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:49:52 -0500
Received: from forwardcorp1a.mail.yandex.net
 ([2a02:6b8:c0e:500:1:45:d181:df01])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xj0cG-0000tC-OO
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:49:51 -0500
Received: from mail-nwsmtp-smtp-corp-main-37 (unknown)
 by forwardcorp1a.mail.yandex.net (postfix) with ESMTPS id 90DE2C0167;
 Wed, 30 Dec 2026 23:49:43 +0300 (MSK)
Received: from [IPV6:2a02:6bf:8080:16b::1:b]
 by mail-nwsmtp-smtp-corp-main-37 with ESMTPSA id gnuHHl3WJiE0-OnTz5LRs;
 Wed, 30 Dec 2026 23:49:42 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1798663782;
 bh=D/IPxzNEL2SSOQBnDYcozN2cRBAahDkxxseC13Lt9dY=;
 h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
 b=whvlD4nsVBDcnkauamUarKyKOX/4liGt1xRkATxH5OdasqVRJt9IUGDA4rE1/81QU
 VQD1bcsaPO2//RQlju+4JdJi8d6+gGx4j8bfCkPpShLx4wc1mJq+6c277zsIr04imu
 chWUgqEP3lxrylScNsumvoVmoFTarinMmBGWmnZ4=
Authentication-Results: mail-nwsmtp-smtp-corp-main-37;
 dkim=pass header.i=@yandex-team.ru
Message-ID: <f520d66f-4dca-4b01-88e4-b79f3e54c788@yandex-team.ru>
Date: Wed, 30 Dec 2026 23:49:42 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] tests/functional: add test_tap_migration
To: Thomas Huth <thuth@redhat.com>, mst@redhat.com
Cc: peterx@redhat.com, qemu-devel@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>,
 Fabiano Rosas <farosas@suse.de>
References: <20261102154041.3799429-1-vsementsov@yandex-team.ru>
 <20261102154041.3799429-3-vsementsov@yandex-team.ru>
 <f91dde5d-019c-40a3-a4db-d72ef07e2677@redhat.com>
Content-Language: en-US
From: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
In-Reply-To: <f91dde5d-019c-40a3-a4db-d72ef07e2677@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a02:6b8:c0e:500:1:45:d181:df01;
 envelope-from=vsementsov@yandex-team.ru; helo=forwardcorp1a.mail.yandex.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.26 15:04, Thomas Huth wrote:
> Am 02.11.26 um 16:40 schrieb Vladimir Sementsov-Ogievskiy:
>> Add test for a new local-migration migration of virtio-net/tap, with fd
>> passing through UNIX socket.
>>
>> Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
>> Acked-by: Peter Xu <peterx@redhat.com>
>> ---

[..]

>> +
>> +GUEST_IP = "192.168.100.2"
>> +GUEST_IP_MASK = f"{GUEST_IP}/24"
>> +GUEST_MAC = "d6:0d:75:f8:0f:b7"
>> +HOST_IP = "192.168.100.1"
>> +HOST_IP_MASK = f"{HOST_IP}/24"
>> +TAP_ID = "tap0"
>> +TAP_ID2 = "tap1"
>> +TAP_MAC = "e6:1d:44:b5:03:5d"
> 
>   Hi Vladimir!


Hi Thomas! And sorry for late answer.

> 
> This test uses hardcoded "tap0" and "tap1" names for the interfaces ... what if there is already such an interface on the host? I think that would result in a clash ... I think this test should handle this more gracefully, e.g. by skipping the test in this case?

It should not be a problem as everything is under separate net namespace [**]

> 
>> +NETNS = f"qemu_test_ns_{os.getpid()}"
>> +
>> +
>> +def ip(args, check=True) -> None:
>> +    """Run ip command with sudo"""
>> +    run(["sudo", "ip"] + args, check=check)
>> +
>> +
>> +@contextmanager
>> +def switch_netns(netns_name):
>> +    libc = ctypes.CDLL(ctypes.util.find_library("c"))
>> +    netns_path = f"/var/run/netns/{netns_name}"
> 
> This is very specific to Linux ... maybe this test should get a @skipUnlessOperatingSystem('Linux') decorator below the other @skip... decorators, just to be sure?

Agree will do.

> 
>> +    def switch_to_fd(fd, check: bool = False):
>> +        """Switch to netns by file descriptor"""
>> +        sys_setns = 308
> 
> setns is only 308 on x86, xtensa and mips hosts ... it has a different number on other host architecture, so if anybody tries to e.g. run this on a ppc64 machine, this falls apart.
> 

Hmm. os.setns() should be better. Still ..

>> +        clone_newnet = 0x40000000
>> +        ret = libc.syscall(sys_setns, fd, clone_newnet)
> 
> So this part doesn't run with sudo, does it? Is this syscall available for the normal users, or does this require any special capabilities?

.. oops right. And more with check=False (by default) I miss checking return value, so the test may indeed end up modifying the host network configuration. [**]

I'll send a v4 with better approach, using "unshare -Urn", which eliminates need for sudo and hardcoded syscall.


> 
>> +        if check and ret != 0:
>> +            raise RuntimeError("syscall SETNS failed")
>> +
>> +    with ExitStack() as stack:
>> +        original_netns_fd = os.open("/proc/self/ns/net", os.O_RDONLY)
>> +        stack.callback(os.close, original_netns_fd)
>> +
>> +        ip(["netns", "add", netns_name])
>> +        stack.callback(ip, ["netns", "del", netns_name], check=False)
>> +
>> +        new_netns_fd = os.open(netns_path, os.O_RDONLY)
>> +        stack.callback(os.close, new_netns_fd)
>> +
>> +        switch_to_fd(new_netns_fd)
>> +        stack.callback(switch_to_fd, original_netns_fd, check=False)
>> +
>> +        yield
>> +
>> +

[..]

>> +
>> +    def setup_shared_memory(self):
>> +        self.shm_path = f"/dev/shm/qemu_test_{os.getpid()}"
>> +
>> +        try:
>> +            with open(self.shm_path, "wb") as f:
>> +                f.write(b"\0" * (1024 * 1024 * 1024))  # 1GB
> 
> Can you use the truncate() function from Python instead?

Will do.

> 
>> +        except OSError as e:
>> +            self.fail(f"Failed to create shared memory file: {e}")
>> +

Thanks for reviewing!

-- 
Best regards,
Vladimir

