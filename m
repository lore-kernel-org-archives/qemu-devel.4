Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61B5606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=sJuKeXvU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj0Hl-00076y-Dq; Wed, 30 Dec 2026 15:28:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xj0Hh-00076T-Lr
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:28:35 -0500
Received: from forwardcorp2e.mail.yandex.net ([2a02:6b8:c32:0:1:45:d181:df02])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xj0He-0007pH-EK
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 15:28:33 -0500
Received: from mail-nwsmtp-smtp-corp-main-37
 (mail-nwsmtp-smtp-corp-main-37.yp-c.yandex.net)
 by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id 51D86C011F;
 Wed, 30 Dec 2026 23:28:24 +0300 (MSK)
Received: from [IPV6:2a02:6bf:8080:16b::1:b]
 by mail-nwsmtp-smtp-corp-main-37 with ESMTPSA id NSufrk3WIa60-53APCu63;
 Wed, 30 Dec 2026 23:28:23 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1798662503;
 bh=csvHbAcz1ZrI5fbP8wiPUcXePbcrYY5hTMQ+v804fpw=;
 h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
 b=sJuKeXvUFXzcNdeclODpkxfMQ+0iylxf0tPnHUkdAJTIo3j4ZCYzRKalHbE35w+Jk
 vo3hgwiesDtd6wXFBv3Rpl4sRvjRLbKinNdfuAgYmyXWttagmzdkWdm2QLSN/hAlsP
 +rTldqGcibmCzkt1O09xS4+MGpMJmVU/x0XpjIqQ=
Authentication-Results: mail-nwsmtp-smtp-corp-main-37;
 dkim=pass header.i=@yandex-team.ru
Message-ID: <584c71e6-c780-426b-985f-e49d4d0d40de@yandex-team.ru>
Date: Wed, 30 Dec 2026 23:28:23 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] migration: Keep MigrationState alive during device
 shutdown
To: Peter Xu <peterx@redhat.com>
Cc: farosas@suse.de, pbonzini@redhat.com, qemu-devel@nongnu.org
References: <20261230150606.2147690-1-vsementsov@yandex-team.ru>
 <azU2u28Mhu0PW4sF@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <0e52e55b-6f4a-43ce-a57e-5a2ef2f11813@yandex-team.ru>
 <azVU9JB8DG0EIzJ0@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Language: en-US
From: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
In-Reply-To: <azVU9JB8DG0EIzJ0@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a02:6b8:c32:0:1:45:d181:df02;
 envelope-from=vsementsov@yandex-team.ru; helo=forwardcorp2e.mail.yandex.net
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.12.26 22:01, Peter Xu wrote:
> On Wed, Dec 30, 2026 at 09:10:28PM +0300, Vladimir Sementsov-Ogievskiy wrote:
>> On 30.12.26 19:52, Peter Xu wrote:
>>> On Wed, Dec 30, 2026 at 06:06:05PM +0300, Vladimir Sementsov-Ogievskiy wrote:
>>>> When a VFIO device fails to stop during vm_shutdown(), its VM state
>>>> change handler calls migration_file_set_error(). This takes the
>>>> migration object's qemu_file_lock, which may already have been
>>>> destroyed by migration_shutdown().
>>>>
>>>> A VFIO stop timeout may trigger an assertion:
>>>>
>>>>     ../util/qemu-thread-posix.c: qemu_mutex_lock_impl:
>>>>     Assertion `mutex->initialized' failed.
>>>>
>>>>     #6  __assert_fail
>>>>     #7  qemu_mutex_lock_impl
>>>>     #8  qemu_mutex_lock_impl
>>>>     #9  qemu_lockable_mutex_lock
>>>>     #10 qemu_lockable_lock
>>>>     #11 qemu_lockable_auto_lock
>>>>     #12 migration_file_set_error (ret=-110, ...)
>>>>     #13 vfio_vmstate_change (..., running=false, state=RUN_STATE_SHUTDOWN)
>>>>     #14 vm_state_notify (..., state=RUN_STATE_SHUTDOWN)
>>>>     #15 do_vm_stop (state=RUN_STATE_SHUTDOWN, send_stop=false)
>>>>     #16 vm_shutdown
>>>>     #17 qemu_cleanup
>>>>     #18 qemu_default_main
>>>>     #19 main
>>>>
>>>> Cancel migration early as before, but keep the main thread's reference
>>>> until the end of qemu_cleanup() so device callbacks can report errors.
>>>
>>> I recall once when I was looking at similar issues, I was trying to reset
>>> current_migration to NULL using some singleton approach, but obviously that
>>> didn't land (which I totally forgot which lands and which didn't..) so the
>>> pointer is always non-null even if the object is freed..
>>>
>>> What I was planning to do is to make all migration functions exported in
>>> misc.h (available to non-migration code) to not crash even if s==NULL (for
>>> case of vfio set file error, it'll just return immediately).
>>>
>>> So indeed I don't think I have good alternatives, but still one nitpick
>>> below,
>>>
>>>>
>>>> Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
>>>> ---
>>>>    include/migration/misc.h |  1 +
>>>>    migration/migration.c    | 11 ++++++++---
>>>>    system/runstate.c        | 11 +++++++++--
>>>>    3 files changed, 18 insertions(+), 5 deletions(-)
>>>>
>>>> diff --git a/include/migration/misc.h b/include/migration/misc.h
>>>> index 86cc7eefd66..bdca95963e5 100644
>>>> --- a/include/migration/misc.h
>>>> +++ b/include/migration/misc.h
>>>> @@ -55,6 +55,7 @@ void qemu_loadvm_start_load_thread(MigrationLoadThread function,
>>>>    /* migration/migration.c */
>>>>    void migration_object_init(void);
>>>>    void migration_shutdown(void);
>>>> +void migration_object_finalize(void);
>>>
>>> Shall we not call it "finalize"?  finalize should be imo reserved for cases
>>> where it really finalize an object, here afaiu we still don't know if the
>>> object will be alive (migration thread holding another one)?
>>
>> Agree. Hmm.
>>
>> migration_object_unref() ?
> 
> Sure, or _release? No strong feelings.
> 
> It's just that no matter which one we use, it'll be only cosmetic to
> release a refcount at the end of main()..  which is a shame, imho. Said so,
> no objection fixing the crash first; I assume keeping one unref is still
> better than doing nothing..
> 

OK. I agree that the patch is not elegant, but it reflects reality :)

Could you then queue this patch with the function renamed to
migration_object_release()?

In my opinion, a better long-term solution would be to get rid of
migration_file_set_error() and rework error reporting to use
ret + errp pattern. And if this is not enough, VFIO could remember
that it failed to stop and then fail migration when saving the device state.
Having a generic mechanism with only one user seems wrong to me.

But that would require a lot more work, as would reworking access to
the migration object to use some thread-safe ref/unref mechanism.

-- 
Best regards,
Vladimir

