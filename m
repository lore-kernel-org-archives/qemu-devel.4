Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AC8606A683
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=RU3C0pu3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xivG6-0006qL-V6; Wed, 30 Dec 2026 10:06:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xivG2-0006po-1R
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:06:30 -0500
Received: from forwardcorp1d.mail.yandex.net
 ([2a02:6b8:c41:1300:1:45:d181:df01])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xivFy-0001JM-Uw
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 10:06:29 -0500
Received: from mail-nwsmtp-smtp-corp-main-50
 (mail-nwsmtp-smtp-corp-main-50.yp-c.yandex.net)
 by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id A20D981051;
 Wed, 30 Dec 2026 18:06:18 +0300 (MSK)
Received: from i115954770.yandex-team.ru
 by mail-nwsmtp-smtp-corp-main-50 with ESMTPSA id H6pock5UM4Y0-InyndXvD;
 Wed, 30 Dec 2026 18:06:18 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1798643178;
 bh=EoiW4SZovhiZGq7289BbqoSfeYREjyWrpsByqg/1ozA=;
 h=Message-ID:Date:Cc:Subject:To:From;
 b=RU3C0pu3im61DSwfTc9yCEccDefAUnoc8uEPral9pjW/udYnTr3+okANJtl3Er7Xd
 nmfGMt7WTkVOXFihDvgBw6Vdmmwix72CTpZ7JRPK4WHRm2GTEDqUxK4WaTUpoSHElB
 ASiDNcBE1WzBfT1BHPwLBp05yNJwnac2h4JhVdt8=
Authentication-Results: mail-nwsmtp-smtp-corp-main-50;
 dkim=pass header.i=@yandex-team.ru
From: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
To: peterx@redhat.com
Cc: farosas@suse.de, pbonzini@redhat.com, qemu-devel@nongnu.org,
 vsementsov@yandex-team.ru
Subject: [PATCH] migration: Keep MigrationState alive during device shutdown
Date: Wed, 30 Dec 2026 18:06:05 +0300
Message-ID: <20261230150606.2147690-1-vsementsov@yandex-team.ru>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a02:6b8:c41:1300:1:45:d181:df01;
 envelope-from=vsementsov@yandex-team.ru; helo=forwardcorp1d.mail.yandex.net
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a VFIO device fails to stop during vm_shutdown(), its VM state
change handler calls migration_file_set_error(). This takes the
migration object's qemu_file_lock, which may already have been
destroyed by migration_shutdown().

A VFIO stop timeout may trigger an assertion:

  ../util/qemu-thread-posix.c: qemu_mutex_lock_impl:
  Assertion `mutex->initialized' failed.

  #6  __assert_fail
  #7  qemu_mutex_lock_impl
  #8  qemu_mutex_lock_impl
  #9  qemu_lockable_mutex_lock
  #10 qemu_lockable_lock
  #11 qemu_lockable_auto_lock
  #12 migration_file_set_error (ret=-110, ...)
  #13 vfio_vmstate_change (..., running=false, state=RUN_STATE_SHUTDOWN)
  #14 vm_state_notify (..., state=RUN_STATE_SHUTDOWN)
  #15 do_vm_stop (state=RUN_STATE_SHUTDOWN, send_stop=false)
  #16 vm_shutdown
  #17 qemu_cleanup
  #18 qemu_default_main
  #19 main

Cancel migration early as before, but keep the main thread's reference
until the end of qemu_cleanup() so device callbacks can report errors.

Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
---
 include/migration/misc.h |  1 +
 migration/migration.c    | 11 ++++++++---
 system/runstate.c        | 11 +++++++++--
 3 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/include/migration/misc.h b/include/migration/misc.h
index 86cc7eefd66..bdca95963e5 100644
--- a/include/migration/misc.h
+++ b/include/migration/misc.h
@@ -55,6 +55,7 @@ void qemu_loadvm_start_load_thread(MigrationLoadThread function,
 /* migration/migration.c */
 void migration_object_init(void);
 void migration_shutdown(void);
+void migration_object_finalize(void);
 
 bool migration_is_running(void);
 bool migration_thread_is_self(void);
diff --git a/migration/migration.c b/migration/migration.c
index 5686209ab11..1a052c8959a 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -400,10 +400,10 @@ void migration_shutdown(void)
     colo_shutdown();
     /*
      * Cancel the current migration - that will (eventually)
-     * stop the migration using this structure
+     * stop the migration using this structure.
+     * Keep the structure alive until migration_object_finalize().
      */
     migration_cancel();
-    object_unref(OBJECT(current_migration));
 
     /*
      * Cancel outgoing migration of dirty bitmaps. It should
@@ -419,6 +419,11 @@ void migration_shutdown(void)
     dirty_bitmap_mig_cancel_incoming();
 }
 
+void migration_object_finalize(void)
+{
+    object_unref(OBJECT(current_migration));
+}
+
 /* For outgoing */
 MigrationState *migrate_get_current(void)
 {
@@ -4061,7 +4066,7 @@ void migration_start_outgoing(MigrationState *s)
 
     /*
      * Take a refcount to make sure the migration object won't get freed by
-     * the main thread already in migration_shutdown().
+     * the main thread in migration_object_finalize().
      *
      * The refcount will be released at the end of the thread function.
      */
diff --git a/system/runstate.c b/system/runstate.c
index 56bfc5b07da..d2a7d8fb71f 100644
--- a/system/runstate.c
+++ b/system/runstate.c
@@ -1140,8 +1140,8 @@ void qemu_cleanup(int status)
     gdb_exit(status);
 
     /*
-     * cleaning up the migration object cancels any existing migration
-     * try to do this early so that it also stops using devices.
+     * Cancel any existing migration early so that it stops using
+     * devices.
      */
     migration_shutdown();
 
@@ -1179,5 +1179,12 @@ void qemu_cleanup(int status)
     qemu_chr_cleanup();
     qemu_display_cleanup();
     user_creatable_cleanup();
+
+    /*
+     * Device shutdown callbacks can still report migration errors
+     * until this point.
+     */
+    migration_object_finalize();
+
     /* TODO: unref root container, check all devices are ok */
 }
-- 
2.43.0


