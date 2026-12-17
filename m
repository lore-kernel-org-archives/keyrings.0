Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538930;
	b=320Lw9Qy2vc0pKAmLXkdpaJYHnRfdL6K+MplPGxKXyfwGfOldfqlSxWDkO5vbLY3gc+e
	 lC3WXuAf/D+uolFYdqTDWRoKY4ATupQ52xRmTxLATEHMNxZ8BiDQ1PN9S3mpKCynEJ1fc
	 +IrM5puFk8lGiEZnsuAsXgc8MHcuM0Sww+6+uS5BDE6OhXgqb2qQ4ieGKuDcUR3toS+Yt
	 Bq5CVAzzXE1SF2vztvMSmVkTcJ6ov5L4Bsm+CUQwhNcEXLtHpv0o+78YbcYfI7t4vgwkn
	 6fu7v2qnjffNgVm6b+NUt9M3KI84ik7zBnc2iWtG9H8NA7cvXsuQyXTKmWL5BkThgWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ip1NZ2yHn9YvtZiPGFkAcOLlSrpVEyfulhwSZOSQfzE=;
	b=nCicVP5Ad0VwAmmS65WZH8pfJTLlL1IOyYh5Yyp+yd8Mo5cvXx2sD7D9VxbjqecRixAl
	 If28i2c19Ou40D+p8g3D1AozBybAVmBKYWvzIJtehYVKzSIojgJSXGfaqdbtpaCgywxU3
	 XhYF0BY6YYug98+SJGeaU88Zek7hUMn7C3lTK+kzhbnsARgWAYgghYdYp/UwceoXU+nQf
	 wbPKN+4N8EAVavbZiWUZhaZW25e3fnfe3GybxhGXbnMjj7ATOZjKSZ9vMnwkIjN0Gqx6U
	 OuK7aPtms51B9tUfyFmiKiucm7nxCozppTQgNj9qkCTfkiz0UYkPwYbHU6PwC8cdz5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql6koMNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BDD606A31D;
	Thu, 17 Dec 2026 20:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql6koMNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 627E81F000DE;
	Thu, 17 Dec 2026 20:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538929;
	bh=Ip1NZ2yHn9YvtZiPGFkAcOLlSrpVEyfulhwSZOSQfzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ql6koMNRyXV115NINhp3dhIUpQJutoXFULVOw8DwmAGPVZP3dbRuGkdBoMqOT7wQu
	 jJDcB64i/M5tqoRm02IEpxrPJMBEYiGHLvQBv3heeRLOhHbqNYYEq7seNutlLEzSza
	 pU2HtPrr/kY6IsUX62cKWzMLGCx3/mQCgAOv0n8Xlk2hpdE+yTif3b3cHWFQ1x/Lk4
	 2fO0TwirX2KzWyQaBYg0IQYc8wrP+JRaCiNPEhDFqJIPuYBq1B4O/PVmSNQtsv1cs5
	 CJzMzDzRiF4hoBbERd9NaBuk6z80sbWlscAXGLZjG1S1l9wwodJpWodGnZPWsKSP8u
	 9zCL0Tk2ibKtg==
Message-ID: <sashiko-outbox-276174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 14/15] selftests: test F_OFD_SEAL_BENEATH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Jann Horn" <jannh@google.com>, "Kees
 Cook" <kees@kernel.org>, "Andy Lutomirski" <luto@kernel.org>,
 =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, =?utf-8?b?R8O8?=
 =?utf-8?b?bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Colin Walters" <walters@verbum.org>, "Paul
 Moore" <paul@paul-moore.com>, "Serge Hallyn" <sergeh@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>, "Kuniyuki
 Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>, "Willem
 de Bruijn" <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, "Jakub
 Kicinski" <kuba@kernel.org>, "Simon Horman" <horms@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jiri Slaby" <jirislaby@gmail.com>, linux-security-module@vger.kernel.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-b4-ofd-seals-v2-14-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-14-96cfcda62dbf@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 20:22:08 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Low] selftests/ofd_seals: missing /proc check in
  no_cwd_and_no_root_of_it()
- [Low] selftests/ofd_seals: hand-rolled pass_fd() and wait_for() in
  beneath.c
- [Low] selftests/ofd_seals: unconditional RENAME_EXCHANGE check on /tmp
- [Low] selftests/ofd_seals: wall-clock time(NULL) checked before round
  0
- [Low] selftests/ofd_seals: end_storm() discards rename_storm() child
  status
- [Low] selftests/ofd_seals: try_at() retries openat() on EAGAIN
- [Low] selftests/ofd_seals: FIXTURE_SETUP(beneath) leaks temp dir on
  failure
- [Low] selftests/ofd_seals: no_eagain_under_a_rename_storm fails on
  openat2 ENOSYS
--

commit 82da8e3762e18b92a1f4b8daf5ed6bb769a30782
Author: Josef Bacik <josef@bacik.io>

selftests: test F_OFD_SEAL_BENEATH

This commit adds the beneath selftest under tools/testing/selftests/ofd_sea=
ls/
to verify F_OFD_SEAL_BENEATH path confinement, seal inheritance on opened
subdirectories, and restrictions on turning a sealed directory descriptor i=
nto
a path.

> diff --git a/tools/testing/selftests/ofd_seals/beneath.c b/tools/testing/=
selftests/ofd_seals/beneath.c
> new file mode 100644
> index 0000000000000..a89cbab2c0a79
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/beneath.c
> @@ -0,0 +1,1219 @@

[ ... ]

> +/*
> + * A walk that openat2() was asked to keep beneath something fails with =
EAGAIN
> + * after a ".." when anything was renamed or mounted meanwhile, anywhere=
 in the
> + * system. That is no answer yet, so ask again a few times. A walk that =
the
> + * seal keeps beneath is not told so, see no_eagain_under_a_rename_storm.
> + */
> +#define AGAIN	20
> +
> +/* openat() and close again: 0, or the errno. */
> +static int try_at(int dfd, const char *path, int flags)
> +{
> +	int fd, tries =3D AGAIN;
> +
> +	do {
> +		fd =3D openat(dfd, path, flags | O_CLOEXEC);
> +	} while (fd < 0 && errno =3D=3D EAGAIN && --tries);
> +	if (fd < 0)
> +		return errno;
> +	close(fd);
> +	return 0;
> +}

[Severity: Low]
Should try_at() retry openat() on EAGAIN?  As the comment above it notes, a
lookup scoped by F_OFD_SEAL_BENEATH is not supposed to return EAGAIN, so th=
is
retry loop silently masks sporadic EAGAIN regressions in tests that use
try_at().

[ ... ]

> +FIXTURE_SETUP(beneath)
> +{
> +	char p[160];
> +	int fd;
> +
> +	strcpy(self->top, "/tmp/ofd_beneath.XXXXXX");
> +	ASSERT_NE(NULL, mkdtemp(self->top));
> +	snprintf(self->root, sizeof(self->root), "%s/root", self->top);
> +	ASSERT_EQ(0, mkdir(self->root, 0755));

[ ... ]

> +	self->dirfd =3D open(self->root, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
> +	ASSERT_LE(0, self->dirfd);
> +}

[Severity: Low]
Can FIXTURE_SETUP(beneath) leak the temporary directory tree in /tmp if one=
 of
the assertions after mkdtemp() fails?  kselftest_harness skips FIXTURE_TEAR=
DOWN
whenever FIXTURE_SETUP fails an assertion, so self->top is left behind on d=
isk
unless setup cleans it up on error (as FIXTURE_SETUP(taking) in flags.c doe=
s).

[ ... ]

> +TEST_F(beneath, no_cwd_and_no_root_of_it)
> +{
> +	char p[64];
> +	pid_t pid;
> +	int status;
> +
> +	ASSERT_EQ(0, seal(self->dirfd, F_OFD_SEAL_BENEATH));
> +	snprintf(p, sizeof(p), "/proc/self/fd/%d", self->dirfd);
> +
> +	pid =3D fork();
> +	ASSERT_LE(0, pid);
> +	if (!pid) {
> +		if (fchdir(self->dirfd) !=3D -1 || errno !=3D EPERM)
> +			_exit(1);
> +		if (chdir(p) !=3D -1 || errno !=3D EXDEV)
> +			_exit(2);
> +		if (chroot(p) !=3D -1 || errno !=3D EXDEV)
> +			_exit(3);

[Severity: Low]
Will no_cwd_and_no_root_of_it fail when /proc is not mounted?  Unlike
proc_fd_link right above it, which skips when /proc/self/fd/%d is unavailab=
le,
this test assumes /proc is present; without it, chdir(p) fails with ENOENT
instead of EXDEV, failing the test and exiting before the fchroot() check.

[ ... ]

> +	/* A file that is no directory may cross, both ways. */
> +	EXPECT_EQ(0, renameat(AT_FDCWD, outside, fd, "inside"));
> +	EXPECT_EQ(0, renameat(fd, "inside", AT_FDCWD, outside));
> +	EXPECT_EQ(0, syscall(SYS_renameat2, fd, "file", AT_FDCWD, outside,
> +			     RENAME_EXCHANGE));

[Severity: Low]
Can this RENAME_EXCHANGE check fail on filesystems that do not support it?
Unlike the directory-exchange checks above, which fail early with EXDEV in
do_renameat2(), exchanging two regular files under /tmp reaches the
filesystem's rename callback and returns EINVAL on filesystems such as 9p or
NFS.

[ ... ]

> +TEST_F(beneath, every_holder)
> +{
> +	int sv[2], copy, got, status;
> +	pid_t pid;
> +
> +	copy =3D dup(self->dirfd);
> +	ASSERT_LE(0, copy);
> +	ASSERT_EQ(0, socketpair(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0, sv));
> +	ASSERT_EQ(0, seal(self->dirfd, F_OFD_SEAL_BENEATH));
> +
> +	EXPECT_EQ(EXDEV, try_at(copy, "..", O_RDONLY));
> +	EXPECT_EQ(0, try_at(copy, "a", O_RDONLY));
> +
> +	pid =3D fork();
> +	ASSERT_LE(0, pid);
> +	if (!pid)
> +		_exit(try_at(self->dirfd, "..", O_RDONLY) =3D=3D EXDEV &&
> +		      !try_at(self->dirfd, "a", O_RDONLY) ? 0 : 1);
> +	ASSERT_EQ(pid, waitpid(pid, &status, 0));
> +	EXPECT_TRUE(WIFEXITED(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));
> +
> +	ASSERT_EQ(0, send_fd(sv[0], self->dirfd));
> +	got =3D recv_fd(sv[1]);
> +	ASSERT_LE(0, got);
> +	EXPECT_EQ(F_OFD_SEAL_BENEATH, seals_of(got));
> +	EXPECT_EQ(EXDEV, try_at(got, "..", O_RDONLY));
> +	close(got);
> +	close(sv[0]);
> +	close(sv[1]);
> +	close(copy);
> +}

[Severity: Low]
Could every_holder reuse pass_fd() and wait_for() from ofd_seals_test.h?
pass_fd() already wraps the AF_UNIX socketpair/send_fd/recv_fd/close sequen=
ce
(and avoids holding sv[2] open across fork()), and wait_for() already checks
waitpid() and WIFEXITED() as open-coded here and in no_cwd_and_no_root_of_i=
t,
fchdir_works_without_the_seal, and execveat_stays_beneath.

[ ... ]

> +static pid_t rename_storm(const char *a, const char *b)
> +{
> +	pid_t pid =3D fork();
> +
> +	if (pid)
> +		return pid;
> +	for (;;) {
> +		if (rename(a, b) || rename(b, a))
> +			_exit(1);
> +	}
> +}
> +
> +static void end_storm(pid_t pid)
> +{
> +	kill(pid, SIGKILL);
> +	waitpid(pid, NULL, 0);
> +}

[Severity: Low]
Does end_storm() hide early failures of the rename_storm() child?  If renam=
e()
fails immediately in the child, it exits with status 1 and sits as a zombie
while the parent runs with no concurrent renames; because end_storm() disca=
rds
the waitpid() status, both rename-storm tests silently pass without exercis=
ing
the race.  Checking that the child was terminated by SIGKILL would catch th=
is.

> +/* Some thousands of rounds, or two seconds, whichever is over first. */
> +#define STORM_ROUNDS	20000
> +#define STORM_SECONDS	2
> +
> +static int storm_goes_on(int round, time_t began)
> +{
> +	return round < STORM_ROUNDS && time(NULL) - began <=3D STORM_SECONDS;
> +}

[Severity: Low]
Can wall-clock time(NULL) in storm_goes_on() cause spurious failures or def=
eat
the two-second cap?  Both rename-storm tests check storm_goes_on() before
iteration 0 and assert EXPECT_LT(0, round), so a forward CLOCK_REALTIME jump
or a brief stall before the loop can make zero rounds run and fail the test=
; a
backward jump makes time(NULL) - began negative and defeats the time limit.
Using CLOCK_MONOTONIC and allowing at least one round avoids both.

[ ... ]

> +#ifdef __NR_openat2
> +		fd =3D syscall(__NR_openat2, plain, "a/b/../../a", &how,
> +			     sizeof(how));
> +		if (fd >=3D 0)
> +			close(fd);
> +		else if (errno =3D=3D EAGAIN)
> +			asked_again++;
> +		else
> +			asked_other++;
> +		fd =3D syscall(__NR_openat2, self->dirfd, "a/b/../../a", &how,
> +			     sizeof(how));
> +		if (fd >=3D 0)
> +			close(fd);
> +		else if (errno =3D=3D EAGAIN)
> +			asked_again++;
> +		else
> +			asked_other++;
> +#endif
> +	}
> +	end_storm(storm);
> +	close(plain);
> +
> +	EXPECT_LT(0, round);
> +	EXPECT_EQ(0, again);
> +	EXPECT_EQ(0, other);
> +	/* That one may be told to try again, and nothing else. */
> +	EXPECT_EQ(0, asked_other);

[Severity: Low]
Will no_eagain_under_a_rename_storm fail if openat2() returns ENOSYS at
runtime?  When __NR_openat2 is defined at compile time, ENOSYS increments
asked_other and fails EXPECT_EQ(0, asked_other), whereas TEST_F(beneath,
openat2) probes for ENOSYS and skips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-ofd-sea=
ls-v2-0-96cfcda62dbf@bacik.io?part=3D14
